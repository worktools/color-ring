
{}
  :about "|Machine-generated snapshot. Do not edit directly — changes will be overwritten. Use `calcit query` to inspect and `calcit edit`/`calcit tree` to modify. Run `calcit docs agents --contract` before mutations; use `--full` for first orientation or changed contract digest. Manual edits must follow format and schema conventions, then run `calcit edit format`."
  :package |app
  :entries $ {} $ :default
    {} (:description |) (:init-fn 'app.main/main!) (:mode :js) (:reload-fn 'app.main/reload!) (:target :browser)
      :feature-policy $ {}
      :modules $ [] |phlox/ |touch-control/
      :type-slots $ {}
  :files $ {}
    'app.config $ %{} 'FileEntry
      :defs $ {}
        'dev? $ %{} 'CodeEntry (:doc |)
          :code $ quote $ def dev?
            = |dev $ .unwrap-or (get-env |mode) |release
          :examples $ []
          :schema $ quote Bool
        'site $ %{} 'CodeEntry (:doc |)
          :code $ quote $ def site
            {} (:dev-ui |http://localhost:8100/main-fonts.css) (:release-ui |http://cdn.tiye.me/favored-fonts/main-fonts.css) (:cdn-url |http://cdn.tiye.me/color-ring/) (:title "|Color Ring") (:icon |http://cdn.tiye.me/logo/quamolit.png) (:storage-key |color-ring)
          :examples $ []
          :schema $ quote $ Map Tag String
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns app.config
    'app.container $ %{} 'FileEntry
      :defs $ {}
        'comp-container $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defcomp comp-container (store)
            let
                states $ :states store
                phlox-states $ states->phlox-states states
                state $ match (get states :data)
                  (:some data)
                    schema/normalize-state $ decode-map-as data app.schema/RingPayload
                  (:none) schema/initial-state
                hue-unit $ :hue-unit state
                n $ :n state
                r1 $ :r1 state
                r0 $ :r0 state
                delta $ :delta state
                center $ :center state
                c $ :c state
                l $ :l state
                color-format $ :color-format state
                color-space $ schema/resolve-color-space color-format
              container ({})
                create-list :container ({})
                  -> (range n)
                    map $ fn (idx)
                      child-pair idx $ let
                          position $ let
                              angle $ -
                                /
                                  * (decode-map-as js/Math.PI 'Number) hue-unit idx
                                  , 180
                                / (decode-map-as js/Math.PI 'Number) 2
                            complex/add
                              []
                                *
                                  + r0 $ * idx delta
                                  phlox.core/ffi-cos angle
                                *
                                  + r0 $ * idx delta
                                  phlox.core/ffi-sin angle
                                , 0
                              , center
                          color $ hcl-color (* hue-unit idx) c l color-space
                        container
                          {} $ :position position
                          circle $ {}
                            :position $ [] 0 0
                            :radius r1
                            :fill $ :hex color
                            :on $ {} $ :pointertap
                              on-fn $ fn (e d!)
                                let
                                    copy-text! $ js-cast copy! $ Fn String (-> Unit) (:features :js-ffi)
                                  copy-text! $ :hex-string color
                                , &unit
                          text $ {}
                            :position $ [] -10 20
                            :text $ :hex-string color
                            :style $ {}
                              :fill $ hslx 0 0 100
                              :font-size 10
                comp-drag-point (>> phlox-states :center)
                  {} (:position center) (:radius 6)
                    :on-change $ on-fn $ fn (position d!)
                      match (phlox-util/val->numbers position)
                        (:some pos)
                          d! :ring-state $ ring-state->prop-map $ assoc state :center pos
                        (:none) &unit
                comp-slider (>> phlox-states :r0)
                  {} (:value r0) (:unit 1) (:min 10)
                    :position $ [] -300 -280
                    :on-change $ on-fn $ fn (value d!)
                      match (phlox-util/val->number value)
                        (:some v)
                          d! :ring-state $ ring-state->prop-map $ assoc state :r0 v
                        (:none) &unit
                    :title "|r0 空间半径"
                comp-slider (>> phlox-states :delta)
                  {} (:value delta) (:unit 0.1) (:min 1)
                    :position $ [] -300 -230
                    :on-change $ on-fn $ fn (value d!)
                      match (phlox-util/val->number value)
                        (:some v)
                          d! :ring-state $ ring-state->prop-map $ assoc state :delta v
                        (:none) &unit
                    :title "|delta 半径增量"
                comp-slider (>> phlox-states :r1)
                  {} (:value r1) (:unit 1) (:min 10)
                    :position $ [] -160 -280
                    :title "|r1 色块半径"
                    :on-change $ on-fn $ fn (value d!)
                      match (phlox-util/val->number value)
                        (:some v)
                          d! :ring-state $ ring-state->prop-map $ assoc state :r1 v
                        (:none) &unit
                comp-slider (>> phlox-states :hue-unit)
                  {} (:value hue-unit) (:unit 0.2) (:min 0)
                    :position $ [] -20 -280
                    :title "|hue-unit 色相步进"
                    :on-change $ on-fn $ fn (value d!)
                      match (phlox-util/val->number value)
                        (:some v)
                          d! :ring-state $ ring-state->prop-map $ assoc state :hue-unit v
                        (:none) &unit
                comp-slider (>> phlox-states :n)
                  {} (:value n) (:unit 0.2) (:min 1)
                    :position $ [] 120 -280
                    :round? true
                    :title "|n 点个数"
                    :on-change $ on-fn $ fn (value d!)
                      match (phlox-util/val->number value)
                        (:some v)
                          d! :ring-state $ ring-state->prop-map $ assoc state :n v
                        (:none) &unit
                comp-slider (>> phlox-states :c)
                  {} (:value c) (:unit 0.1) (:min 1) (:max 230)
                    :position $ [] 260 -280
                    :round? true
                    :title "|c 彩度"
                    :on-change $ on-fn $ fn (value d!)
                      match (phlox-util/val->number value)
                        (:some v)
                          d! :ring-state $ ring-state->prop-map $ assoc state :c v
                        (:none) &unit
                comp-slider (>> phlox-states :l)
                  {} (:value l) (:unit 0.1) (:min 1) (:max 100)
                    :position $ [] 260 -230
                    :round? true
                    :title "|l 亮度"
                    :on-change $ on-fn $ fn (value d!)
                      match (phlox-util/val->number value)
                        (:some v)
                          d! :ring-state $ ring-state->prop-map $ assoc state :l v
                        (:none) &unit
                comp-format-switcher color-format $ fn (format d!)
                  d! :ring-state $ ring-state->prop-map $ assoc state :color-format format
                  , &unit
          :examples $ []
          :schema $ quote $ Fn schema/Store (-> phlox.schema/PhloxElement) (:features :io :js-ffi :state)
        'comp-format-switcher $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn comp-format-switcher (format on-change)
            comp-tabs
              [] ([] :hcl |HCL) ([] :hsl |HSL) ([] :hsluv |HSLuv)
              , format
                {} $ :position $ [] 440 -240
                , on-change
          :examples $ []
          :schema $ quote $ Fn Tag
            Fn Tag phlox.schema/PhloxDispatch $ -> Unit
            -> phlox.schema/PhloxElement
            :features :io :js-ffi :state
        'hcl-color $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn hcl-color (h c l color-format)
            let
                make-color $ js-cast makeColor $ Fn Number Number Number String (-> JsObject) (:features :js-ffi)
                hex-number $ js-cast hexNumber $ Fn JsObject (-> Number) (:features :js-ffi)
                hex-string $ js-cast hexString $ Fn JsObject (-> String) (:features :js-ffi)
                rgb-string $ js-cast rgbString $ Fn JsObject (-> String) (:features :js-ffi)
                color $ make-color h c l $ match color-format
                  (:hcl) |hcl
                  (:hsl) |hsl
                  (:hsluv) |hsluv
              app.schema/ColorData :hex (hex-number color) :hex-string (hex-string color) :rgb $ rgb-string color
          :examples $ []
          :schema $ quote $ Fn Number Number Number schema/ColorSpace (-> schema/ColorData) (:features :js-ffi)
        'ring-state->prop-map $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn ring-state->prop-map (state)
            {}
              :hue-unit $ :hue-unit state
              :n $ :n state
              :r0 $ :r0 state
              :r1 $ :r1 state
              :delta $ :delta state
              :center $ :center state
              :c $ :c state
              :l $ :l state
              :color-format $ :color-format state
          :examples $ []
          :schema $ quote $ Fn schema/RingState
            -> $ Map phlox-schema/PhloxChildKey phlox-schema/PhloxPropValue
        'state-value->prop $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn state-value->prop (v)
            match v
              (Bool b) b
              (Number n) n
              (List xs) xs
              (Tag t) t
              (schema/RingState s) (ring-state->prop-map s)
              (Map m)
                foldl (to-pairs m)
                  assert-type ({}) (Map phlox.schema/PhloxChildKey phlox.schema/PhloxPropValue)
                  fn (acc pair)
                    let[] (k item) pair $ assoc acc k $ state-value->prop item
          :examples $ []
          :schema $ quote $ Fn schema/StateValue (-> phlox-schema/PhloxPropValue)
        'states->phlox-states $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn states->phlox-states (states)
            foldl (to-pairs states)
              assert-type ({}) (Map phlox-schema/PhloxChildKey phlox-schema/PhloxPropValue)
              fn (acc pair)
                let[] (k item) pair $ assoc acc k $ state-value->prop item
          :examples $ []
          :schema $ quote $ Fn (Map Tag schema/StateValue)
            -> $ Map phlox-schema/PhloxChildKey phlox-schema/PhloxPropValue
          :tests $ [] $ %{} 'TestEntry (:name |converts-store-states-for-phlox-children)
            :code $ quote $ let
                slider $ {} (:dragging? true) (:x0 24) (:v0 50)
                raw-states $ {} (:data app.schema/initial-state)
                  :r0 $ {} $ :data slider
                phlox-states $ states->phlox-states raw-states
                child-state $ phlox.core/>> phlox-states :r0
                ring-props $ ring-state->prop-map app.schema/initial-state
                decoded $ app.schema/normalize-state $ decode-map-as ring-props app.schema/RingPayload
              assert= app.schema/initial-state decoded
              assert= ([] :r0) (phlox.util/prop-cursor child-state)
              assert= slider $ phlox.util/prop-map-or child-state :data $ {}
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns app.container
          :require
            phlox.core :refer $ defcomp >> hslx circle text container create-list child-pair on-fn
            phlox.complex :as complex
            phlox.comp.drag-point :refer $ comp-drag-point
            phlox.comp.slider :refer $ comp-slider
            phlox.comp.tabs :refer $ comp-tabs
            app.schema :as schema
            |../assets/colors.mjs :refer $ makeColor hexNumber hexString rgbString
            |copy-to-clipboard :default copy!
            phlox.util :as phlox-util
            phlox.schema :as phlox-schema
    'app.main $ %{} 'FileEntry
      :defs $ {}
        '*store $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defref *store schema/store
          :examples $ []
          :schema $ quote $ Ref schema/Store
        'dispatch! $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn dispatch! (op)
            when
              and dev? $ match op
                (:states _ _) false
                (:ring-state _) false
                _ true
              println |dispatch! op
            let
                op-id $ let
                    gen-id $ js-cast nanoid $ Fn (-> String) (:features :js-ffi)
                  gen-id
                op-time $ decode-map-as (js/Date.now) Number
              reset! *store $ updater @*store op op-id op-time
            , &unit
          :examples $ []
          :schema $ quote $ Fn schema/Op (-> Unit) (:features :io :js-ffi :state)
        'dispatch-phlox! $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn dispatch-phlox! (op)
            match op
              (:states cursor data-opt)
                match data-opt
                  (:some data)
                    dispatch! $ schema/Op :states
                      decode-map-as cursor $ List Tag
                      decode-map-as data $ Map Tag schema/GestureField
                  (:none) &unit
              (:op op-tag data-opt)
                match op-tag
                  :ring-state $ match data-opt
                    (:some data)
                      dispatch! $ schema/Op :ring-state $ schema/normalize-state (decode-map-as data schema/RingPayload)
                    (:none) &unit
                  :tab $ match data-opt
                    (:some data)
                      dispatch! $ schema/Op :tab $ decode-map-as data Tag
                    (:none) &unit
                  :add-x $ dispatch! $ schema/Op :add-x
                  :hydrate-storage $ match data-opt
                    (:some data)
                      dispatch! $ schema/Op :hydrate-storage $ decode-map-as data schema/Store
                    (:none) &unit
                  _ $ raise |unknown-color-ring-op
          :examples $ []
          :schema $ quote $ Fn phlox.schema/PhloxOp (-> Unit) (:features :io :js-ffi :state)
        'main! $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn main! ()
            let
                on-fonts-ready $ js-cast whenFontsReady $ Fn
                  Fn (-> Unit) (:features :io :js-ffi :state)
                  -> Unit
                  :features :js-ffi
              on-fonts-ready $ fn () $ render-app!
            add-watch! *store :change $ fn (s p) (render-app!)
            println "|App Started"
          :examples $ []
          :schema $ quote $ Fn (-> Unit) (:features :io :js-ffi :state)
        'reload! $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn reload! ()
            if (js-nullish? build-errors)
              do (println "|Code updated.") (clear-phlox-caches!) (remove-watch! *store :change)
                add-watch! *store :change $ fn (store prev) (render-app!)
                render-app!
                let
                    hud-ok! $ js-cast hud! $ Fn String String (-> Unit) (:features :io :js-ffi)
                  hud-ok! |ok~ |Ok
              let
                  hud-err! $ js-cast hud! $ Fn String (JsNullish JsObject) (-> Unit) (:features :io :js-ffi)
                hud-err! |error build-errors
            , &unit
          :examples $ []
          :schema $ quote $ Fn (-> Unit) (:features :io :js-ffi :state)
        'render-app! $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn render-app! ()
            render! (comp-container @*store) dispatch-phlox! $ {}
          :examples $ []
          :schema $ quote $ Fn (-> Unit) (:features :io :js-ffi :state)
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns app.main
          :require
            |nanoid :refer $ nanoid
            phlox.core :refer $ render! clear-phlox-caches!
            app.container :refer $ comp-container
            app.schema :as schema
            app.config :refer $ dev?
            app.updater :refer $ updater
            |../assets/fonts.mjs :refer $ whenFontsReady
            |./calcit.build-errors.mjs :default build-errors
            |bottom-tip :default hud!
    'app.schema $ %{} 'FileEntry
      :defs $ {}
        'ColorData $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defstruct ColorData (:hex Number) (:hex-string String) (:rgb String)
          :examples $ []
          :schema $ quote StructDef
        'ColorSpace $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defenum ColorSpace (:hcl) (:hsl) (:hsluv)
          :examples $ []
          :schema $ quote EnumDef
        'GestureField $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defunion GestureField Bool Number (List Number)
          :examples $ []
          :schema $ quote UnionDef
        'Op $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defenum Op (:add-x) (:tab Tag)
            :states (List Tag) (Map Tag GestureField)
            :ring-state app.schema/RingState
            :hydrate-storage app.schema/Store
          :examples $ []
          :schema $ quote EnumDef
        'RingField $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defunion RingField Number Tag (List Number)
          :examples $ []
          :schema $ quote UnionDef
        'RingPayload $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defunion RingPayload RingState (Map Tag RingField)
          :examples $ []
          :schema $ quote UnionDef
        'RingState $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defstruct RingState (:hue-unit Number) (:n Number) (:r0 Number) (:r1 Number) (:delta Number)
            :center $ List Number
            :c Number
            :l Number
            :color-format Tag
          :examples $ []
          :schema $ quote StructDef
        'StateValue $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defunion StateValue app.schema/GestureField Tag app.schema/RingState (Map Tag app.schema/StateValue)
          :examples $ []
          :schema $ quote UnionDef
        'Store $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defstruct Store (:tab Tag) (:x Number)
            :states $ Map Tag app.schema/StateValue
          :examples $ []
          :schema $ quote StructDef
        'initial-state $ %{} 'CodeEntry (:doc |)
          :code $ quote $ def initial-state
            RingState :hue-unit 12 :n 120 :r0 50 :r1 20 :delta 3 :center ([] 0 0) :c 100 :l 80 :color-format :hcl
          :examples $ []
          :schema $ quote RingState
        'normalize-op $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn normalize-op (op)
            match op
              (:add-x) (Op :add-x)
              (:tab tab)
                Op :tab $ decode-map-as tab Tag
              (:states cursor data)
                Op :states
                  decode-map-as cursor $ List Tag
                  decode-map-as data $ Map Tag GestureField
              (:hydrate-storage data)
                Op :hydrate-storage $ decode-map-as data app.schema/Store
              (:ring-state data)
                Op :ring-state $ normalize-state $ decode-map-as data RingPayload
              _ $ raise |unknown-color-ring-op
          :examples $ []
          :schema $ quote $ Fn Input (-> Op) (:generics Input)
          :tests $ []
            %{} 'TestEntry (:name |decodes-slider-and-drag-point-gestures)
              :code $ quote $ let
                  slider $ {} (:dragging? true) (:x0 24) (:v0 50)
                  drag $ {} (:dragging? true)
                    :x0 $ [] 2 3
                    :p0 $ [] 4 5
                assert=
                  Op :states ([] :r0) slider
                  normalize-op $ :: :states ([] :r0) slider
                assert=
                  Op :states ([] :center) drag
                  normalize-op $ :: :states ([] :center) drag
            %{} 'TestEntry (:name |retains-legacy-ring-state-maps)
              :code $ quote $ let
                  expected $ Op :ring-state initial-state
                assert= expected $ normalize-op $ :: :ring-state
                  {} (:hue-unit 12) (:n 120) (:r0 50) (:r1 20) (:delta 3)
                    :center $ [] 0 0
                    :c 100
                    :l 80
                    :color-format :hcl
                assert= expected $ normalize-op $ :: :ring-state initial-state
        'normalize-state $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn normalize-state (data)
            match data
              (RingState state) state
              (Map fields) (decode-map-as fields RingState)
          :examples $ []
          :schema $ quote $ Fn RingPayload (-> RingState)
        'resolve-color-space $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn resolve-color-space (format)
            match format
              :hsl $ ColorSpace :hsl
              :hsluv $ ColorSpace :hsluv
              _ $ ColorSpace :hcl
          :examples $ []
          :schema $ quote $ Fn Tag (-> ColorSpace)
        'store $ %{} 'CodeEntry (:doc |)
          :code $ quote $ def store
            Store :tab :drafts :x 0 :states $ {}
          :examples $ []
          :schema $ quote Store
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns app.schema
    'app.updater $ %{} 'FileEntry
      :defs $ {}
        'assoc-state-path $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn assoc-state-path (tree path data)
            match (first path)
              (:none) tree
              (:some k)
                let
                    rest-path $ rest path
                  if (empty? rest-path) (assoc tree k data)
                    let
                        branch $ match (get tree k)
                          (:some existing)
                            match existing
                              (Map m) m
                              _ $ assert-type ({}) (Map Tag app.schema/StateValue)
                          (:none)
                            assert-type ({}) (Map Tag app.schema/StateValue)
                      assoc tree k $ assoc-state-path branch rest-path data
          :examples $ []
          :schema $ quote $ Fn (Map Tag app.schema/StateValue) (List Tag) app.schema/StateValue
            -> $ Map Tag app.schema/StateValue
        'updater $ %{} 'CodeEntry (:doc |)
          :code $ quote $ defn updater (store op op-id op-time)
            match op
              (:add-x)
                let
                    x $ :x store
                  assoc store :x $ if (> x 10) 0 $ + x 1
              (:tab tab) (assoc store :tab tab)
              (:states cursor data)
                assoc store :states $ assoc-state-path (:states store) (conj cursor :data) data
              (:hydrate-storage data) data
              (:ring-state state)
                assoc store :states $ assoc (:states store) :data state
          :examples $ []
          :schema $ quote $ Fn app.schema/Store app.schema/Op String Number (-> app.schema/Store)
          :tests $ [] $ %{} 'TestEntry (:name |preserves-ring-state-and-child-gestures)
            :code $ quote $ let
                ring $ assoc app.schema/initial-state :center $ [] 8 13
                slider $ {} (:dragging? true) (:x0 24) (:v0 50)
                drag $ {} (:dragging? true)
                  :x0 $ [] 2 3
                  :p0 $ [] 4 5
                updated $ -> app.schema/store
                  updater (app.schema/Op :ring-state ring) |id 0
                  updater
                    app.schema/Op :states ([] :r0) slider
                    , |id 1
                  updater
                    app.schema/Op :states ([] :center) drag
                    , |id 2
              assert=
                {} (:data ring)
                  :r0 $ {} $ :data slider
                  :center $ {} $ :data drag
                updated :states
      :ns $ %{} 'NsEntry (:doc |)
        :code $ quote $ ns app.updater
