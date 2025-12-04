import React, { useEffect, useState } from "react";

const fetcher = (pushEvent, eventName, payload = {}) => {
  return new Promise((resolve, reject) => {
    pushEvent(eventName, payload, (response) => {
      if (response && response.error) {
        reject(response.error);
      } else {
        resolve(response);
      }
    });
  });
};

export default function Home({ pushEvent, onHandleEvent }) {
  const [number, setNumber] = useState(null);
  const [order, setOrder] = useState(null);

  const sayHello = () => {
    pushEvent("say_hello");
    console.log("send");
  };

  const fetchData = async () => {
    try {
      const result = await fetcher(pushEvent, "get_orders", {});
      setOrder(result);
    } catch (err) {
      console.error("Error fetching orders:", err);
    }
  };

  useEffect(() => {
    onHandleEvent("random:update", (payload) => {
      setNumber(payload.value);
    });
  }, [onHandleEvent]);

  return (
    <div className="flex flex-col gap-4 w-full  justify-center items-center">
      <div className="flex gap-2">
        <button class="btn" onClick={sayHello}>
          Say Hello!
        </button>

        <button class="btn" onClick={fetchData}>
          Fetch data
        </button>
      </div>

      {order && <pre>{JSON.stringify(order)}</pre>}

      <div className="flex flex-col items-center mt-4">
        <pre> Random number from server: {JSON.stringify(number)} </pre>
      </div>
    </div>
  );
}
