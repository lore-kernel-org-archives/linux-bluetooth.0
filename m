Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797005903;
	b=IqS66xOpiubTM3G2uNtxvcwxbfMr3QkSMpDY3GW957rjGanvHjFUqE58p6fPbU5+/la/
	 2VWvnjuT0U0CWFWXyVh65hLq1o5Kqrg+eHdbOFLfxtmO1Tc6bMSveYG4zveZZzyqTyaQ7
	 Tga1LZudhAMuxNuU+Fp01yjgiRjpNg4LuMfffPkpa444UTWjIqMC9a0jsWoA8Iu8KaN7L
	 SJbhJ4Tvkt9CcK/2txSJ8jfjIpLhaLd1+rvCBn0FIgXcUX4St9erN7QP63VIDhOiqCs/3
	 h8M8IBJi7zJP4JMUYw5xmbK6UjtVBtQJbnUFfYGd6dLkeB4pnUV41QhamKJoO/5LiMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797005903;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=CraWPEHi5mDhcY4/d/tnibO3dh4Bw1fvqY/iHS9RVL0=;
	b=Bms/KCJCaYnfU8gB2fv1PnFDC/y0oKZZge8LRis9A7u2+hcbj8tgE2kfLJWT/XTEMLVq
	 eEOx0Pqz1BURqZZmj+8SeiCab7QU7Q7YDOoBDNK/pmnkxqpyqRoitt1G8hYbM5d4pxzUw
	 6jZ9jLWl0lzOPccu8STPxWoPOxKK9QRtusvPz11UplJJQmDbT742Io4OLtSmNGAIbPbTx
	 DgWReY46U/GmnX6OVrI2fJlzDpHq+tOEfhWt6aK9KeqjJLx8EwaiDcMp//FOdPhYy253C
	 YKhMXnIXZbn+6u2CoM9THq7JTn/NRVBn62fRwv4lrkGiFTjHYg1tUgfHNdbUrSDhv5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VufKefWo;
	arc=none smtp.remote-ip=209.85.222.45
Received: from mail-ua1-f45.google.com (mail-ua1-f45.google.com [209.85.222.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63893606A6A1
	for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 16:18:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63893606A6A1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VufKefWo
Received: by mail-ua1-f45.google.com with SMTP id a1e0cc1a2514c-97ccbba8e86so288032241.3
        for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 08:18:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797005902; x=1797610702; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=CraWPEHi5mDhcY4/d/tnibO3dh4Bw1fvqY/iHS9RVL0=;
        b=VufKefWo1woruXlc6/cGdzkhoSOSrc00evhIrN9ueowy9SYF5BejZYUl6ug6Vf2tXb
         gUolXw7Esoy8RA+R1ckHKO86W5C7/KlCIlGCNUs+tw2UyP3ztaakkFsKA1OPObtSe5wl
         MVfvM3LD0z9dVtCpOGlf6tEDgZtvqGCqe9d8QaK3Y9JRgFCvdllaO56ElLPUX34SkARI
         Vp1YcGp1JNB4xr8orI6ViNlsBWEH8Miy9KFen5uOpZxkipopU482ZtnMeeb68q5PUW8v
         QTJyL1dnNYhyhWNUe9wHRjVM6VXt0Nl+RpAU309Wp6AzktYScRKph5smCBLoHNRcDsKo
         S7Tg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797005902; x=1797610702;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=CraWPEHi5mDhcY4/d/tnibO3dh4Bw1fvqY/iHS9RVL0=;
        b=0wQroPUVTIzrNcwSyZmx0zzofDC1InrNVF2vVubs0XcZyQ6ywIRjZsB0z2I3GoT1Ie
         9w+V7IBawWhaElx81dbTIZQj6eXmrb7PsnmIMFlooeeq8+PAgfBGxxgtdqcUgwGj1xDW
         /nK8pbVUr3vycgNsrtrmS0s8Hu4joP8mM62KruHlLB2pCpal9Ivm6WRqM8BVOKgSi8GD
         ORx3zE7hrcUvqHI+ykAv3rVE63wEV/UBKqUG1lWDC7PbEgsy2KdpGH46jDqDrhp+Q6zq
         CUFanwbB22zOJq/xPk+ghejicCAih94Zt+tV+u/3LuU0GDNf82RoCCfXmz5pYQT7LDrO
         Y8UQ==
X-Gm-Message-State: AB4q+uH+Y4stUbTCF+2D/MbP7f9ZLoidgfWbKrO6hqWgkHsVlUoOL3O6
	QVRZFSPVS8Pnlr4aBuLHI4rAUfUQOsd6nRqQM3NI4M6AnLK/Nhwl5HhKnE7TlyR4
X-Gm-Gg: AZFdTZe0P4dcC3rU/ch4kDA8PIBVnsiGPILtJy2a+jd1JmqGsJANRO562YfeVvJtdc8
	dbZufBmmSByHXoO6oYp7XywF1dOSWO6XVKD+/QJWKLQpNZMou3jz1QSH1pGne4603Vq4dLdKRea
	mJwm+B7NdLwKAqlzDnQAVKnZgTsp3KJAynGbvzI7Wkyx+rPL6wRfsNa9rszAawS5pTc5gTGIr+/
	3jRKuaa3ZVPfv5InB8mQqYo3yDR/DQQdfBrgij9Ua0c1GOhWKuhG5kAqyl8Kmtq+yf5jrfUWk5k
	3+/VuJytDV0G9BDKs1JRDhI18NvTN0kLc3DO4Smmcl390xyA3MChoRx5GMnrtF+NxPK7Jx7ffr1
	xvAEWvaGh3fxAM5dleJttui54BU/q0LtUTk6hEV/p8t0EnyC4V8y+svRV8Knyw98/SkhSVs3LIX
	2pJ4Rj1znH/ltPHBXHtvdC4CL14sbX3uSoNVE1aQgptWRqU+CJchovraHJBpx83/VnWvHHw9tqM
	wZnXtCKomonodaNmX2tLolxj6PHcH9IXqhVkfzaG+jPqQUiEK5ZlHr62QeJZqrWtW13SiLgG75l
	tpM17aTxr63puNbMrtmjY3GyjABGFxmPQaHEBeTGbGg9DiKk1FWe3GIRLNa5S65Q1i4DfeDV4XG
	Ym9ZeIDTAoxa99uvI9Mb3OtVM6ZJyeykgmr2FzY/eVxY53SrpfCLHCi4=
X-Received: by 2002:a05:6102:2928:b0:7db:21f1:67bd with SMTP id ada2fe7eead31-7db7330ec6fmr2316443137.36.1797005902217;
        Fri, 11 Dec 2026 08:18:22 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7db727854casm1367496137.0.2026.12.11.08.18.21
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:18:21 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v4 37/39] doc/functional-gap: Document controller mode test case
Date: Fri, 11 Dec 2026 11:17:41 -0500
Message-ID: <20261211161743.4125097-38-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211161743.4125097-1-luiz.dentz@gmail.com>
References: <20261211161743.4125097-1-luiz.dentz@gmail.com>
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

Describe the controller being configured in the mode ControllerMode sets
even if it was left powered in another one.

Assisted-by: OpenCode:claude-opus-5.5
---
 doc/functional-gap.rst | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/doc/functional-gap.rst b/doc/functional-gap.rst
index 28ff371adfd3..acb6b9732d49 100644
--- a/doc/functional-gap.rst
+++ b/doc/functional-gap.rst
@@ -255,3 +255,22 @@ test_gap_rfcomm_power_cycle
 
 :Notes: As for test_gap_discoverable_power_cycle, the controller is
 	turned off with ``power off`` rather than **rfkill(8)**.
+
+test_gap_controller_mode[dual|bredr|le]
+---------------------------------------
+
+:Setup: One host, running `bluetoothd` with ``ControllerMode`` set to
+	the parameter, and `bluetoothctl`. As for every test, the controller
+	is powered on before `bluetoothd` starts, and may have been left in
+	another mode by a previous test.
+
+:Steps: ``mgmt.info``.
+
+:Expected: The current settings include ``br/edr`` and ``le`` with
+	``dual``, ``br/edr`` and not ``le`` with ``bredr``, and ``le`` and
+	not ``br/edr`` with ``le``.
+
+:Notes: BR/EDR can only be enabled or disabled while the controller is
+	powered off, so `bluetoothd` has to power it off to switch the
+	mode, which it did not do, leaving the controller in the mode it was
+	found in, e.g. BR/EDR enabled with ``ControllerMode = le``.
-- 
2.56.1

