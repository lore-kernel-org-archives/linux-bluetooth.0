Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797281438;
	b=dPs+SWiFTIBDUl8Q/76ROlspxfXNl1KPeBxN7383ZkOnrEMszE4Ea+wm4EKeNiPkHJ84
	 drCJmJXY/yCDSNsqpBIldMkhSKqAh9hpf2YPvZVElIUAnBhXbTAIKS7cNRGBEPEdgQaOw
	 LFSwimwm9Zpcl/0KBz4lfrfN94dYFqCZsgXu8I/E2+HsJBvw5wPe9fsXY6OaAsgtc357/
	 S2qnD5ixDDzukXgVMsQiGEcjVn9Hc+WJQa9istkFaSSr1hxspH/ru7s1hOJxwW+d6sVvS
	 MrdtsqgjuWhVt8e6JIbc052HkcrU54pB5wKg2aoy6CKvREB6UYampYA8Z6O5FluSnrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797281438;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=zCC5d8rX21QJfIP3zfwUsWzJ/lU8bg+m2J9wwSKO+fE=;
	b=TvV84j/mvd7T0J9Tebe941aY70IXFKTjA8ZqwU3WTvDj5DF7dicdLaqyGCltjOBvWUwL
	 UfhN22XDQa7bN5FtIQR+JPhkOUX4HyFLNwbYHOM/nN+1Z+iGCbwhDFM365Jff1aAB0dlg
	 mkgrjIwb93EoOGfUUR9G1m7GpYm6YZbMrOEcUoLjzHtAe/rFX9K72zBu2QbwwgYg3dXRV
	 6dUcDcL8RQKV+FzaE9u37EgJtyKHOKwDL3KZxOyBv+PF5dexwiJ6GsgamCL70B1a9mgNE
	 1YDyuLu0A1RQnT/42FQGek6RuSbBCvCx4Psj9zTLsoLJoNqQ+AbrgY1o5qyMqyUMWvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="NDhHDgi/";
	arc=none smtp.remote-ip=209.85.222.41
Received: from mail-ua1-f41.google.com (mail-ua1-f41.google.com [209.85.222.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2C2F606A31D
	for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 20:50:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2C2F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NDhHDgi/
Received: by mail-ua1-f41.google.com with SMTP id a1e0cc1a2514c-99f22e15866so2254949241.1
        for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 12:50:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797281437; x=1797886237; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=zCC5d8rX21QJfIP3zfwUsWzJ/lU8bg+m2J9wwSKO+fE=;
        b=NDhHDgi/tOxrmpPf4tJcIW//Cp62KV6CAtygk9tTiFb8XiJ3Npa98/rSigUldQsKBA
         GUF5kbmH2w4BFwe2jjE0SVfgsiGRKC+5WtND3d/FIRiWQ1WbAy2Rie2mRQA6QryBNi1t
         OhjLchDLDW8yqvoYFhvT5hGx3s6b4yItcKpNS41B34lFm/juDpbhZstT6nhd/WZtrIYv
         9gngdE/nZxzfhWSYEYWVD7wxRDOkQ65I5O8Zr3Vzuc5ZCivHvH83mCfLUnWiCYMm1s0t
         71zeyuyZ3QrDi8G433dKdNVNGjfg2fUY2mqaUyc7wUz8gOM8srHHVTUTAm00VkfxR9ke
         10TQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797281437; x=1797886237;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=zCC5d8rX21QJfIP3zfwUsWzJ/lU8bg+m2J9wwSKO+fE=;
        b=IEQFw7lYWCBk/yEJjKyG2Wta5GASJBpGmODpER6qCZUwzjT43gW96TfNZBHGdeoovL
         VK/eEnu0hCUxf4b24sIfUV4Q6E/8yATSXhYuXjKKPentYw/PytUOrIk4r3mA8yzag2BD
         MvsQ3QEwkiLCZo5ZwMQKMKwCHCp8/tHqKTI6mPgIJ6ZVEdNn742DqF/LzzTMl9RFtua5
         TU3FUtsph2D9zMOUEkpgbpz32JBdxWXUK2vv35u7H06HfEKOJ0x1i6m0yi4G4RfGZCW5
         xAMjIZvO8dgipuwu/TWaxpkbB8Jv4Ubar/KRySjD6ZBAHS5jfDVK6WYNGAxc1r0zZWGc
         VTew==
X-Gm-Message-State: AB4q+uFmEJGYu/o4i2311W6PIaiGToP9ZnNfWNBclEqUy4LOJnWn07wW
	SejHGl1AfCR4YHVQFR92nUfTJB8q7BdFoL6TZEi8nfG/YEGegmF4f7EzPoRUATPG
X-Gm-Gg: AZFdTZfl8iXtc1IdmOd3M254lufu26OsgGEnKpBcf8EsvxcDBBXq77Sof9ukG4MCgEv
	CsqaVdLevWIueC6YgijwKHU3M0RcAU2SofqhAv01GgVA9ZvCIWHW9ZpHbFz+17G9rXTZhj9lhTv
	KQ796R7puqGUax28txlO/gUUeWW2V3oNNMEsvXjShmWBpKnYVNBkgo9n4/Z1zpVi2GNQdIls72R
	Kcp+5IyRzDCJLrjq/nTAh361OHzyEvRnB8Vwshh9RmdC+6pt3C2qhtWmM6baEXSwDeOt5dffFEW
	GbXXhi3LuZ72JS2MrD++gopFDWdKjJi1c6yPQUA+kM3IpqgvsXk7ft4zLteB/Y8qA4JK3eB+pbY
	rj7vXedsOwT/r/27ArG/XoKj05neYPgeSzBVp0wr2Zquv2e9bvd0JAYr6TdNwilcoLJHuUZvk2W
	EVLXobCiqifjeHzfca3pLkmE3jYjyo4P1GpCqqyIQNFF1khYk85L50pgPgbuwarOk58A17mxvAc
	1mnHrPWUp0DLp+zxUfNl0IJD+RplTIMaGYTTeJO4rqMWzGzyuTTE45hfJoaIckp68hF0J9qGTrD
	h2CeqbTkkjvLXTMmz8anM28N19wDSujvVPBnMsQjErykC3BX78cmmKzgqqhSIX1W0Yb62Th0cOk
	ti/GLge/eBc+JAR3yYWe9X6gHbZxMynbEwtWyTn5aNpBAFdEMuaKgLNUX/SXLUaHHPwJAJSNjVm
	IR
X-Received: by 2002:a05:6102:5107:b0:7c7:f976:ea9c with SMTP id ada2fe7eead31-7db88c8789bmr4729751137.13.1797281436938;
        Mon, 14 Dec 2026 12:50:36 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7dbbe2deff7sm18401137.5.2026.12.14.12.50.35
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 12:50:36 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v1 0/2] Discoverability across suspend and resume
Date: Mon, 14 Dec 2026 15:50:24 -0500
Message-ID: <20261214205026.1370609-1-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>

Document how suspend affects Set Discoverable and check both timed and
unlimited discoverability with mgmt-tester. Timed discoverability ends
before Controller Suspend, even if the timer would expire much later.

The tests require the kernel series "[PATCH v1 0/3] Bluetooth: Fix
discoverable timeout handling".

Luiz Augusto von Dentz (2):
  doc/mgmt-protocol: Define discoverable timeout handling on suspend
  mgmt-tester: Check discoverability across suspend and resume

 doc/mgmt-protocol.rst |  11 +++
 tools/mgmt-tester.c   | 203 ++++++++++++++++++++++++++++++++++++++++++
 2 files changed, 214 insertions(+)


base-commit: c0a730900122b0aa87b01e748870280f8d8ea35e
-- 
2.56.1

