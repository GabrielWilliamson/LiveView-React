import React from "react";
import ReactDOM from "react-dom/client";
import Home from "../components/home";

export const HomeHook = {
  mounted() {
    const rootElement = this.el.querySelector("#root");
    if (!rootElement) return;

    const props = {
      onHandleEvent: this.handleEvent.bind(this),
      pushEvent: this.pushEvent.bind(this),
    };

    this._reactRoot = ReactDOM.createRoot(rootElement);

    this._reactRoot.render(<Home {...props} />);
  },

  destroyed() {
    this._reactRoot?.unmount();
  },
};
