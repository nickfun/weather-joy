(import "spork/httpf")

(def my-server (httpf/server))

(defn my-html-response [name]
  [:html
   [:head
    [:style ".greeting { color: blue; }"]
    [:title "Hello, " name]]
   [:body
    [:h1 (string/format "Hello, %s!" name)]
    [:p
     {:class "greeting"}
     (string/format "Hello, %s it is nice to meet you!" name)]]])

(defn my-debug-route
  {:path "/"
   :render-mime "text/html"
   :route-doc "this is the debug route, it has debug code and data."}
  [request post-data]
  (def name (get-in request [:query "name"] "World"))
  (setdyn :response-code 201)
  (my-html-response name))

(defn my-other-route
  {:path "/o" :render-mime "text/html"}
  [request post-data]
  [:body [:h1 "hello!"] [:div "world!"]])

(httpf/add-bindings-as-routes my-server)

(httpf/listen my-server "localhost" "8000")
