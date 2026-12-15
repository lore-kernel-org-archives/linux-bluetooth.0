Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797343145;
	b=ZaAGr0a8GIgsI2ov9CxKVn08Kw/jvhpW1Gp86bZ4Z6piuuxzti1erfw8qrgDXRDycQO6
	 Ihl3LrICVtKPyqUx4xH8u6/Sw0e63sqJEbTvdnavMiJ3Ceyn4D8zK5a7N9ggoD6nBlTRE
	 q0cs5eLWWIyPEVdflq/RbBYue4fJLouU8XdzdtzfXTXET4m9bGz5Jl565SUBP5fpmsRX/
	 jqevWr6x13RPkjBKo22pweLYs9CPN7JP9xpJY+8aIzwy13NthXz0FXxDhIdfinj56ICX/
	 D4xmcQ5U2NmyxJcezbuyv9EdnsdyUMhwXJ5TEDVfQkGA4ZvVsOIswOPWM84HHicNfAw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797343145;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=T0/PhlZlAR7pZYKXfGtdXY0fkvdJKhLLdKEzZyCZ1ko=;
	b=4uNV4KM/3VStorqpWTaCEo6kbl/lZjc5tzJq4XJek1KVXUFfBvsWAmW0w6E1kxw73ZNU
	 qq1ROHR0cNK48g4OlgH134vTVZMRzZXk5tfCnDeM+BaF5uJN9EceAnWw+dQFlDJVAJN+S
	 YYFWspdLcSdoyI2aSqvAyOQb89zcOxeBNatYqo3CeWzGy/iVdLWsGOIBbS+f36Tu4TakQ
	 qgis0GwnPwcQ700dk4oHfqWBKiDZooFOJ7nxKtukx2h+jCbND2UqWtHO41CWx/fVjAghg
	 UJnTirAIo7fzwv+gL4Y4MRoYp1wlVZ0zjf6xyPz3ljBkHJj3ZuP67bv1CYiYLC2maug==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ka5bAqWt;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.178
Received: from mail-yw1-f178.google.com (mail-yw1-f178.google.com [209.85.128.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DC9B606A31F
	for <linux-bluetooth@vger.kernel.org>; Tue, 15 Dec 2026 13:59:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8DC9B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ka5bAqWt
Received: by mail-yw1-f178.google.com with SMTP id 00721157ae682-8b4e2fcc300so8126217b3.2
        for <linux-bluetooth@vger.kernel.org>; Tue, 15 Dec 2026 05:59:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797343144; cv=none;
        d=google.com; s=arc-20260327;
        b=F4Ty4gTuFcKCxGPdsn0fEDOw9WFgx3AVlWbPTr6emGrBn3CS5zT44mxpx72sem0Pv4
         hnd4DoyGVHwY0vTvgj2aRDpaVio8ivALV5Ii7P5MXd80st3tFEiRUNcqv70SQEWrEuih
         OmGGcWITAFyv9ttpHmGZ4Xr/K5JGb05lBP4m67YU01VIucKNmcISdV/euEK/JwjW7fWe
         AScnUUC74q/L5ZwYCeeMb9q5hVEg/I83NPbCrKUcWLWiRjH6y13yzukuIOTxjGqbvFXF
         Am3QvLJ84ldbLsikRv8MVEnBNncy/xTQrWINJcX7JIro9Sx5nxFGvVYUSBlieAVDF1Ih
         K+Ag==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=T0/PhlZlAR7pZYKXfGtdXY0fkvdJKhLLdKEzZyCZ1ko=;
        fh=E/Vt3qnWYqHCawaZQaZmIDPYtUllqhzEgJybu6KiMPQ=;
        b=VHl0goxfLjSKxp+DVjIfsS5mF4sj9UeV3ZpCI3F4SEtiJqhlPK5SzwPEhtfGpVIvPl
         18UX2TbMWkclZOlRhPQTFeG5DZi0oLH4o+V22Qaz1Kaqw4C51jqZiv2fGUs8k+QqNlTm
         ZJhX7bJziy5hIq0CvSaWpDqh61Wrfl/WsGv4DfOkWR78AwmQo4bQLUyDFSznRk4L2e7M
         x2rcm8uJJL6CmUlfuu7MOSw8rxWJTqhJCKne2qC7j9kxzGF2QKZ2E9kkhFyjIxvkWLMK
         t4Bdw+WASt33X05vnfIWCx/QCDCMolC7vF/XgmVQ7k/bcqMuWwxw1FSdcxQ41WPS+2XF
         j5RA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797343144; x=1797947944; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=T0/PhlZlAR7pZYKXfGtdXY0fkvdJKhLLdKEzZyCZ1ko=;
        b=Ka5bAqWtcC6pgkXnpI14ukzUd0AHr1W7xAirj9ar5cqCJimrBnSVPr+UYealyM41/b
         9gZeFHlf9WXwjLkpe3tutpq5E3lkfzQVXFhDX291DQNHuw3CTb/UuBAx9B/O5Xp9sAWO
         lR+9GORAM9CEN9yO0w2XYQ0jeI1tVun1Ecu9uIm5B7I+GowcDmVurgilB4i2VDzeputq
         Xcu+znyyCt84//L3sCFfEQn/HPkDIs1//LQMguWdfUE4pFhfqhrpgOAyhVE93VRV6kvJ
         QTj7VJrfi4trObN4BScG0OI6kUP1SjqUzEZId3uvy82undme3WjOQMLqDVdXCJuCNqB5
         ASDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797343144; x=1797947944;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=T0/PhlZlAR7pZYKXfGtdXY0fkvdJKhLLdKEzZyCZ1ko=;
        b=gjFfUCr1hgbeGGNh618NcuBBTGhSQcnJTrcqoxzKP4Pilb9Gu7BIg24LQV9uZ/8Rn7
         jVO5LdKnWkWxVrecWmDGNO0XUOJKVKA95ziU6DBi8ONt7eTSgNMUWab8Ele/vjneashM
         0kNWNIpUA8ExrmSSXt1N4xaVEqymFQjZiLoq3LIaHrFjdSi0TrNEu6nBJ/y0vp8WoTtl
         mTKVnzIQ4Pafv7VR7NhHsgfu8fbtgnYDGoNc8vCLDbXwTHLdaI47ocCN6Hj1Fpuk4huF
         3QoGXvPTWOn8pKZzq5jhP7jSWo96CYg9qeXCnyAiiCZNh3BWsBHSPJA0RWsrsN39A0zp
         Yb1g==
X-Gm-Message-State: AB4q+uFgwA5xSgEoumd10T1mKMv6BKVBfQm+IA4NkNB2j/CFidpgXv8c
	W1i2SY2AjzRGhs1o5vQe4Jd6u51t74sLHQTPH6c7/XlZaAprOBEMM2WFG4mH3oVrlz98stdFMwP
	X0rV5gysDjagOyyrW4moDxf876d0dT8Q=
X-Gm-Gg: AZFdTZf2Ivja9LzJ8aHope6HbN+TRIZrM7O766zs+kyqkWKtriwN/xYBvJBZWl8aIT4
	cnuQu85nV26UBtkiUT546j/bvBzbWJZWRFu2PRWAqKzvsR0uBczPPKOgoVxduFON0QjV2qQTUCx
	vHj3vNGlqRYPsDGGKQ4/QBABREyzHp9Cso5alKNMqUr9oyBDfy7uSiz3/przbVgIPHIaHdkyB19
	8AAW8Vrm6O5Qgyv44QcjTGFhWbaMnjvJ1wYVs5r7gKXL9YdvPwJ7rI0VbicC/qNovp8l8/nMKp7
	s0iVPW0KRVI/OUEj6n7bIS4sJ41KTeXk3EUjPgtxNDxHHEcPFFCimfuQarUdwPMCuHhh9oUc4mi
	zAcA3n+OPbgjHS1ERDArk6YjWu/qHx5tlwvaA14h1AQ9yoZc+Kn40FTaEcFXkTk40b2KHA8aqqD
	RkStPojH7BWZbo/Qzomqr3YFJmSVjjNwy4G0IV5LAXhrk6/q2+pZeJx0kO
X-Received: by 2002:a05:690c:c4fa:b0:8b4:dd47:151f with SMTP id
 00721157ae682-8b77751dd45mr37954407b3.43.1797343144495; Tue, 15 Dec 2026
 05:59:04 -0800 (PST)
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <TYCPR01MB1202199450BAB1E7DCC3E5578A0512@TYCPR01MB12021.jpnprd01.prod.outlook.com>
In-Reply-To: <TYCPR01MB1202199450BAB1E7DCC3E5578A0512@TYCPR01MB12021.jpnprd01.prod.outlook.com>
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Date: Tue, 15 Dec 2026 08:58:52 -0500
X-Gm-Features: Aa3M54qKzBp2KqnEHIJ3A9-PdXa1PsmCra2NMaA8JcMyZDSq6aynGvXy6h3k2Iw
Message-ID: <CABBYNZKbzqm7T8foUdT6ZM5ct0edff6Kd-S+Cq3+ExugiP_wEg@mail.gmail.com>
Subject: Re: [REGRESSION] Bluetooth: L2CAP: MTUsig (48-byte) check breaks
 Huawei FreeBuds 3
To: liao ken <lparam@live.com>
Cc: "linux-bluetooth@vger.kernel.org" <linux-bluetooth@vger.kernel.org>, 
	"regressions@lists.linux.dev" <regressions@lists.linux.dev>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi,

On Sun, Dec 13, 2026 at 12:49=E2=80=AFAM liao ken <lparam@live.com> wrote:
>
> Hi,
>
> After upgrading to a kernel containing the commit:
>
>   Bluetooth: L2CAP: reject BR/EDR signaling packets over MTUsig
>
> my Huawei FreeBuds 3 headphones can no longer stay connected and audio
> playback is completely broken (endless connect/disconnect loop).
>
> Environment:
> - OS: Ubuntu 24.04.5 LTS, BlueZ 5.72, PipeWire 1.0.5
> - Adapter: Intel AX201 Bluetooth (8087:0026, ibt-1040-4150.sfi v60-48.23)
> - Last known good kernel: Ubuntu 6.8.0-142-generic (also 6.8.0-144-generi=
c)
> - Broken kernels: Ubuntu 6.8.0-146-generic, Ubuntu HWE 7.0.0-44-generic (=
7.0.14)
>
> Symptoms & HCI/L2CAP trace:
> Right after ACL authentication and encryption succeed (Encryption Change =
[v1]),
> the Huawei FreeBuds 3 sends an L2CAP Echo Request on CID 0x0001 with L2CA=
P
> length 68 bytes (command payload 64 bytes):
>
>   1. FreeBuds 3 -> Host:
>      L2CAP Signaling Channel (0x0001), Length: 68
>      Echo Request (0x08), Identifier: 0x81, Command Length: 64
>
>   2. Host -> FreeBuds 3:
>      L2CAP Signaling Channel (0x0001), Length: 8
>      Command Reject (0x01), Identifier: 0x81
>      Reason: Signaling MTU exceeded (0x0001), Maximum Signalling MTU: 48
>
>   3. ~230 ms later:
>      HCI Disconnect Complete (0x05)
>      Reason: Remote User Terminated Connection (0x13)

Device seems unable to process that the MTU is 48 even though we
inform it when rejecting. This might be because it doesn't understand
Reason 0x01 or something. We could raise the MTU to match 68 octets,
but other devices might require even higher MTUs.

> In bluetoothd logs, A2DP/AVCTP/HFP all fail with:
>   profiles/audio/a2dp.c:connect_cb() HUP or ERR on socket: Connection res=
et by peer (104)
>   profiles/audio/avctp.c:avctp_connect_cb() HUP or ERR on socket: Connect=
ion reset by peer (104)
>
> Verification:
> I rebuilt bluetooth.ko for 7.0.0-44-generic with the following one-line
> workaround in net/bluetooth/l2cap_core.c (l2cap_sig_channel):
>
> -       if (skb->len > L2CAP_SIG_MTU) {
> +       if (skb->len > L2CAP_SIG_MTU &&
> +           !test_bit(HCI_CONN_ENCRYPT, &hcon->flags)) {

Ok, so the reasoning for this change is that if the device is paired,
we can trust it won't nest commands? Afaik, the original problem that
the commit "Bluetooth: L2CAP: reject BR/EDR signaling packets over
MTUsig" tried to fix was the latency buildup from processing multiple
commands in a single command, which is allowed in BR/EDR. Therefore, a
bigger MTU allows more commands to be nested. Is this suggesting
different MTUs for encrypted versus unencrypted links?

> With this change, FreeBuds 3 connects immediately and A2DP audio works
> stably again, while unencrypted/unauthenticated oversized signaling
> packets are still rejected.
>
> Would it make sense upstream to either restrict the 48-byte MTUsig check
> to unencrypted links, or raise the accepted BR/EDR signaling MTU above
> the 48-byte minimum so existing devices like Huawei FreeBuds 3 do not
> regress?
>
> #regzbot introduced: Bluetooth: L2CAP: reject BR/EDR signaling packets ov=
er MTUsig
>
> Thanks!



--=20
Luiz Augusto von Dentz
