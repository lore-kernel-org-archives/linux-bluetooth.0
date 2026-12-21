Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797814436;
	b=hOO/LE2di+x1d2eaDPNRpNuR7PNEqxUeQZz8IJc22q6JEHK7Pf3phhnofDBQCDoBeuuQ
	 Mk32xkfyvFPDZl8NBbCImbLdyNgT1oYd3mUvkUZ2gyZByFYuqGxlmgc10t5jK9GuyrMLs
	 AEg6kFN9Up8fpbO7sQ3VV5dm3RwTsne3wjQetHb+dwCVKidIuTWKzGQfy73kacoqQF9/2
	 kx42yjnFhLB4DAu5G8i/ntY9b4J2l5AEGI/lkLKRauadViikwg0mLMdR5KdMYffQcizzm
	 BpY62uGZKrJcXXd3FVMjp8BY0+xVLI5sbiXrXMRnILb0vsK2bCzI/8FssiqWn623syw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797814436;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Content-Type;
	bh=7Tn5Go+oR+gqER4/eU+G99J8+vEcpw0KFjZFFzt06xo=;
	b=TYw0Rq5izYhkEiIPYQd9qnbCcW9TsxJYMJkqdsrn/jsF/zhHUV6ap7GF1SyiRueLj82e
	 dV1WJ5lne3DyYEi6SPFsAcpKpidulmM/0/Qt+xs0xYRC9ISs286V259mTyb9m27MAQowk
	 fejrAAep0MoMw4whhn192VJWyf40D9jYtwaA1gGnEYEEP5d0SX1q/dm+ZNNtlIrGOoEUM
	 BxQuogKPlNWF9ohIdlEaV0cdfbXXzYE/o7nOuFfm7m+jIdaqfW4KN7Orj+OBWoJvYGrPj
	 0aIWZ/qyhwhRC81qa+GxBQnOyo4IQ1mE7aZCMjOdZ2/2j0WL9Pa6iPZQRbBecWvr6Kw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ogUgdVxB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.169
Received: from mail-yw1-f169.google.com (mail-yw1-f169.google.com [209.85.128.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA2E1606A31A
	for <linux-bluetooth@vger.kernel.org>; Mon, 21 Dec 2026 00:53:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA2E1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ogUgdVxB
Received: by mail-yw1-f169.google.com with SMTP id 00721157ae682-8b5f67966adso32372457b3.3
        for <linux-bluetooth@vger.kernel.org>; Sun, 20 Dec 2026 16:53:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797814435; cv=none;
        d=google.com; s=arc-20260327;
        b=guzJMs8o6WAxjYYkiqZ8JQF0C36mCVckTGDmeSnisc9GP2mlBlpNAGLtEOyuBlHOmB
         21u5jwmGBmYSsZXCq8gKbRS29g7gRMok6rTlY95gzY/tGDGwxYJQIByhqZdnW+BE1wfC
         wuCTTunELrZgGwKrctHjmmyUSqi90/0sv7LaDh3glCsizueHz01jnQDpltPpEJm5S8LR
         u4Zpq3JZBgnOXN+LEE64KSSaJXjWTTh8s+FfzD/i/OGIrmhCHBRlcZun6OT+XxygwCRB
         nda2+25iCLUHZ+QUQHzSmOJ6+2tChHMAzKjdcDg+5p34TyF+ksM8Kw6T8NYSd1ZDiCWI
         3AsA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=7Tn5Go+oR+gqER4/eU+G99J8+vEcpw0KFjZFFzt06xo=;
        fh=PvMa58vUwbew9GmMy3a1DXe9eRVYEyngqA4ZDMUF2Ak=;
        b=W8z2g+Zo8zIq/WlrzAHgQj6QD9EU1qYUnFigmgb2pSn/+k9YNxBz+GuJFjUqB3fZ+/
         c7JMZJ1M1XL++VWgp4sOQv5sYyXMK35SMIVWxYi4DDx2ZA1txUddMCS+6fD3zVu2sQg0
         XyYjNoJ6nCfgkbv+ZqfUW9Nae/kjTRrFmZ4kkm7AB/+OnRypLLlk6lz6FbtKv5It1ctE
         6UW/MT7pNHp8K+YI4OZhygp4dw3MgsoFvgZufrflY22LVmwcjBrbMDcM0RFSTyhdn91k
         Ep+Lq4ezxeAHDoLpy3jZWW72naVrq+xsUK9O1BXs5yFDKnVoul9nE9ClV3rCa1wYgZdV
         uulw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797814435; x=1798419235; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:mime-version:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=7Tn5Go+oR+gqER4/eU+G99J8+vEcpw0KFjZFFzt06xo=;
        b=ogUgdVxBSRTmBSssuFgj27kWzhl7ad8CVFyjCIjn298BO3wsT8RzIJUTt9ack3sg+U
         h+AvGE1QlbVagjlD6n4jbpt7o+Ko9tyq6DwiVoALCh4BLBmKY0scis2Vv3Fij1rMaUsy
         dsxbGySjo+hJNBpBA0C6GaUwoy72ByTYnKKVvu8G4TEM8pL7jNG5qdZxo0EdbITZ4WZq
         X0z2ppP26caG3XlzX2QzEqqYvlHpwRkoYFiEOtDJWhTbHd/AcaDWgdfWW2fterhZ1vLt
         JPjAjCgGi7rrelnGtHOfs1F4hAwoWc5f0JIvSQayV7zl4hjkL+H2XKBb7/F11AAPXaI1
         WKEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797814435; x=1798419235;
        h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7Tn5Go+oR+gqER4/eU+G99J8+vEcpw0KFjZFFzt06xo=;
        b=g7IfQOt5EF4RviRvyH+XodbOFAWuGhFx2lsyWbTV3CUicihbY7UrJiEohXmgqqkztZ
         aZvmdmCnpQI8eoyu7fftyfbDMjGOTZkMoBZ9PH1t553fAKXMeQ1O/KN1xkK86MCU/EH7
         gJlM7QTDaqNvzc2DxCVVSOVVlEdpg5pFlWeORVg8Mg+h8DfvEAgVwpf6L7gb7B7I12TC
         pLlB0lP9AgSZrIw7MFTM5U/Urr5K28l5mPSgVNLgWikuf5StXumdXgl0ESsyA7KWcRuB
         UHqGtE6Dy2SOtoY7fMMTsPYLT7eX3L1toFNitjRWPKinoD1d/wdqQqfpPPAyRZ6kJwCA
         OEEQ==
X-Gm-Message-State: AB4q+uHDkbRNfT9aATyUk3IYhCUx/3HzKDJu+qkuIxnoybfb0mvN66RN
	YktTh8Te8HfNZ6RoXfEgKP52V70gwU1FOMG+EHQW/aeNQ1bPofMu7R8c2q8J2ZNc0pSGnZz7+wc
	Ldv5THRCsRrycw1WoQt+LMNSdk34M9SOxLEMtql0=
X-Gm-Gg: AZFdTZdnZ85b2LeShgOLJlFHdiF58lfz+XFtIkkt91XlyGan92wuIEYPUgoErjZF9tg
	hRxJbCiXk3rJmQnzqwT0C8Riwbyp63HLrdP4zX5Gr1ef7APXe5zWiXK9N50NrUBBqkfMmeC14ay
	XCyQAaPPb86CsWIAxFnhY4i5rnXIhBkiDPseYzdyKBpR4rRM/5uQ/Ky5dJbRrH43RlmiXnQ8RHu
	3BYL11f4BMl/QNivYxP6Zonta7gFlCwTmObpMBq728POgxS14N+LkzS/xTOQZAtplEIeARskUjn
	X9Q2La52smlmih9cRPH6fP3tTlOM0Bw2zbmqr26DFSGwjnjsAeKszChzL+/WnzlJntHWN8/bb6K
	DWdzjLbWw/sgWRKwcFO71OmigVa1twFC8a7voiHoDi09Y2axL9hySdfe3a19f
X-Received: by 2002:a05:690c:8:b0:8b9:64d:7813 with SMTP id
 00721157ae682-8b9064d87dcmr1737977b3.27.1797814434846; Sun, 20 Dec 2026
 16:53:54 -0800 (PST)
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: =?UTF-8?Q?Seraf=C3=ADn_Fdez?= <malamilk@gmail.com>
Date: Mon, 21 Dec 2026 01:53:44 +0100
X-Gm-Features: Aa3M54oxV4WpCI5LZcErd3Qp-ord0faKGXY8yJeDoeDS5EKq3RX9X2a3_2gnEeA
Message-ID: <CAM39NyVSq7a=nsj3brofnG-AXCSnt1pLd_whvPncmsE_Y6-Yuw@mail.gmail.com>
Subject: btrtl/btusb: RTL8761BU enters unrecoverable USB reset storm after autosuspend
To: linux-bluetooth@vger.kernel.org, barak@cs.nuim.ie
Content-Type: text/plain; charset="UTF-8"

Hello,

I can confirm the same issue on another system using the Realtek
RTL8761BU Bluetooth adapter (USB ID 0bda:a725).

System details:

- Distribution: Linux Mint (Ubuntu-based)
- Kernel: 7.0.0-48-generic
- Adapter: Realtek 0bda:a725
- Firmware: rtl8761bu_fw.bin, version 0xdfc6d922
- Driver: btusb / btrtl

Symptoms:

Bluetooth discovery was unreliable, often failing on the first
attempt. Kernel logs showed repeated errors including:

- command 0xfc61 tx timeout
- RTL: Read reg16 failed (-110)
- Resetting usb device
- USB transfer errors and repeated device resets.

Workaround confirmed on my system:

Disabling USB autosuspend for the adapter by setting:

/sys/bus/usb/devices/<device-path>/power/control

to on immediately improved Bluetooth discovery.

I initially tried a udev rule, which worked when triggered manually
but did not reliably apply during boot.

The reliable solution was a systemd oneshot service that waits for the
USB adapter to appear, identifies it by vendor/product ID (0bda:a725),
and writes on to its power/control attribute.

After enabling this service:

- The adapter starts with power/control=on.
- Its runtime status remains active.
- Bluetooth discovery succeeds on the first attempt, including after reboot.

This confirms that USB autosuspend is involved in the problem and that
disabling it is an effective workaround.

I hope this additional report helps identify and fix the underlying
issue in the kernel driver.

Best regards
