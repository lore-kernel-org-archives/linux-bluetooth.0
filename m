Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796524883;
	b=cJE8YBq+rd09ggRTyHorLI7CeRdmo2mzmsGPE29Wj+cqQhPosxgmJSuI6hVnDHzSR+F8
	 WjVIWEabBIXbAubO34cNWKX11wsJU0JiX7qka49y7uWJSgC9QXQBhTUeX3pWA0pDVVonr
	 w8ZHjAwWN7CubzoamjKVQZGCmbHcH0R1eins5PWMEa86e9wQK2XC9+6EQJ+2XsjPn0k8n
	 Mud5xbfsBHGG8U3T8hQPHHj99HGHNorZpEjMCvqMQn6ORdIcNy2Ny34QixcbagykMf9IB
	 9hL783Bcs2lxtom7wWUrCeK8Tf26TSsomhlrOC9xqm/xjT1RTlm1KfFuP97oeZPoNRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796524883;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=J5857WXQP8q1uFGOTYglm1B/QyI47+OIrcyjyQTvw5M=;
	b=pG7l0v9CzkNHLOMxzLyvm4vSHdgg9QyPRz6kcTSLMx85D5MoLD50KH1IuDk8UyPVx8zw
	 yn75pRFIBOpo27wlxSrLuzZw28ioCg8fhmv2TEhGdNekm1pnckxo05G7xmS3sA7hfHhMX
	 RBGZpVPy1HEcAOQ4fMAQ4wgERBw5pXDGVQ+F1p+Xcy2fxl6TxhIaRZzAGANRjpt2bsB9m
	 8jyW3XwiXXPft2u301zPvn0GTHc63+yZM3yTh4zmJJT2wXpCALaOzhYL1jf852Wc5vBHu
	 yVIYOT8C1pvQfxqsvjP7pIfqxf6hDgY0RGMdmhItOPZ8mDH2H9aFLmKvJg52kX8VJYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BgAeYZHv;
	arc=none smtp.remote-ip=209.85.161.41
Received: from mail-oo1-f41.google.com (mail-oo1-f41.google.com [209.85.161.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33981606A31F
	for <linux-bluetooth@vger.kernel.org>; Sun,  6 Dec 2026 02:41:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33981606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BgAeYZHv
Received: by mail-oo1-f41.google.com with SMTP id 006d021491bc7-70b875f6f1fso1734312eaf.2
        for <linux-bluetooth@vger.kernel.org>; Sat, 05 Dec 2026 18:41:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796524882; x=1797129682; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=J5857WXQP8q1uFGOTYglm1B/QyI47+OIrcyjyQTvw5M=;
        b=BgAeYZHvREgCrmVyGN+OQFOP/SS5P/XrurIm3juGZ8Z5ZafaBoOhKpq8uTBK1/dzm0
         alqyg9QJXfKSicwvKA1tsezRFEPGmFUKxjdD3GufFBCeYU2PON5AgURTkd0vsh0x/uaC
         rIH9jSKUNKqzNsbskVokO+Xmsm9igzyj2DslE8/awMG5XLcCDgn7p/QH8sekupNDScK2
         UwJP2wqjyQatxgG6deFjpDkwfXjHZRonDXqi4CiZ6+mLxGR2Ryjg6feJAoR2YG2An7u0
         S7g3Nt4zUDsRRtGyuuKDLwcb/q0R81t2aV4qvKhiusfNQSMdIxI3EALzmkM8/qGkhFyx
         DDqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796524882; x=1797129682;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=J5857WXQP8q1uFGOTYglm1B/QyI47+OIrcyjyQTvw5M=;
        b=B39izG1hUvIejwLJ4IzkK5rxDZwP0RmoHMN2RSMaOR5TLHE2+gcXhVWkckQoJGQGwB
         X0AohuerYWDBWs0yiwvL7n9bwjWb9hs0gFI8O/vmIvAP/hSWxWrCJrd6/g+HGwqeB3JQ
         V83S4qywZoQ9PVQv44hcQGHOFtGTySLmTvDseP6HDB+GCyk5xP2IYLpjxhL/dwx0iMqX
         /kA+QzR54KRo/vf2RpLcboB5xCg1olIl31RPLvPiR4SAxOgFZNBqwX0RiFzaFSrtAUqp
         /N9RLlSqd6NR2X20VjuCqJDL+5XOV0lIb3Eh/86xVvRHhd/rotE+CgbXWwMPQTd9Vlyu
         xbVw==
X-Gm-Message-State: APuU4Z8JR63QgrIuskB3pWHzqhPebMdxHVUAjy/XOHEBOhlHO/MDP8uY
	524cgCuDdin0uNjYm+b/U/qGBvijGr8seRebLE7571cd8qGYCVoM9nBDFDENgg==
X-Gm-Gg: AZFdTZe7WqACuNxCoNEf/rb4zIVBZ9JkrHmYOp5QPuVnke9eLHN8ARX42MBtzImUWIp
	qu94AXynxGsd9p8Qs6owK5ka4NsOtJ60uaVzJOoAH/wkoQCBYdtkylICLreHWGXgZ7jAgsWSLnN
	BUFZBnrwogNNatXpfIolVCuN+8qmoLCPQM3ynjiriv5yXEEVtzojB0FC1rxMq+81t9LzQX4VuOo
	P7Yi1yenkQ6yUpjiUtE2Tm4zZleGns0KvKgrtgGQ2qhxrnB/kYB07Pos1FK/n9nmJ5efRr3FWVq
	kW7jHU0fu38wMcaO+rRuXGM8KIercqK1CfuW1pmRe2ifx7avvmyGXeTVYgdGTsgqm3EWuRa2j47
	nc3XANRGsMM2lEftrxI+7Envmx8/Tzj1UCfN/ig6hNm5NgEAJLllVExNVGjqjPHpz0Q0S6EWqSF
	4tjFJpmM/qlZ6OXQEbyQTzEQVm/ip2CNKe1zDCYb6/hULwc0mRoDbks6iecMrtiGs8OY/2vzjJV
	TNPbGZQM9JzufZPCDkhlgL9KbmsGNjvRoSi9OPsA13ciEUYhbksWE/LcU4LaORJ
X-Received: by 2002:a05:6820:1606:b0:71a:efbe:ef1e with SMTP id 006d021491bc7-71bf1acf201mr5225298eaf.8.1796524882132;
        Sat, 05 Dec 2026 18:41:22 -0800 (PST)
Received: from [172.17.0.2] ([20.125.228.212])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71beef0644asm6055687eaf.1.2026.12.05.18.41.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 18:41:21 -0800 (PST)
Message-ID: <6b14cb51.def8e1cc.27e407.d105@mx.google.com>
Date: Sat, 05 Dec 2026 18:41:21 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============0866315750717127548=="
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: bluez.test.bot@gmail.com
To: linux-bluetooth@vger.kernel.org, noplatinumfound@protonmail.com
Subject: RE: [BlueZ,v2] main.conf: Add SecureSimplePairing option
In-Reply-To: <20261120144201.19188-1-noplatinumfound@protonmail.com>
References: <20261120144201.19188-1-noplatinumfound@protonmail.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============0866315750717127548==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is an automated email and please do not reply to this email.

Dear Submitter,

This series was picked up by the CI more than 2 weeks ago and the pull
request created for it is still open, which means the series was never
applied to the tree.

   Series:       [BlueZ,v2] main.conf: Add SecureSimplePairing option
   Pull Request: https://github.com/bluez/bluez/pull/2858
   Created:      2026-11-20 21:43:12+00:00

The pull request has been closed and no further action is taken on this
series.

If the change should still be considered, it must be resent to the Linux
Bluetooth mailing list (linux-bluetooth@vger.kernel.org) so that it is
picked up again.

---
Regards,
Linux Bluetooth

--===============0866315750717127548==--
