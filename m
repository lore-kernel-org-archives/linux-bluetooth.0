Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796937122;
	b=2t0tpw/rg/hO/zsgq71u+C3liCGLYhZ1AIq3VG4EBOwi7pNefpbY/zKFKDlSIt7IFNaK
	 MejT21bFYHup+1PXTv790XJKEqjqpO15+vL57NYAcOrcGnf+vaT0pat57u11ZSPpadYrd
	 d8wSyZh2wfz98tf9T2yqWCfOHH8142pc+LOuRBVihB7nuKuHf4K6nq7kOinJk2EESQvHw
	 pikJTCCpOiTLg3cYuA+OTKteVeFdH2H2C7wF4mFzmDQ8X9OOOLqlDI9AJyaGQ4Zzr5Ca6
	 mFum9NkwEow4Twro9VUkTSDUmOjBmdWdR/ubRysu5wbNkRkDApBseCzNAwFT87Ekxjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796937122;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=hvLaZTsi0kGNdUkb5JP5oywJvZCyVxGzxjpSCI0ly7I=;
	b=tRHNvMyu5FYuaIvs6Yt3IPZPSZFE2U3uLv4oUGWwEhd4gslCAeWrd1OM+PCa2PUkdq5w
	 Sa/s4nXTZLVg913vkuk7jcKX05C96WdM3vdPnpmjFjTBjaUqcdZk5cejCE5XiVyllXRj/
	 YOmZuiAtvu8BqZ9UEdIYJKsJ1JesaZe9BEadjEbghH3oDMqsdUJ7olwSIjTbmHYGqOI/5
	 HMDjB9bxv21GrO7+SIPFOq0IRYBmZSNeTrQPoKgbz3cbsJIBE7oclDq5xiz4bbzFfeyEN
	 TG1uwy2Ng6cbi2RL/XFX5X2jBDM1NUpJwOcVox0i7F5ujZfk3jrRZfcnthf7XIJqroQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tGRNYV2J;
	arc=none smtp.remote-ip=209.85.221.169
Received: from mail-vk1-f169.google.com (mail-vk1-f169.google.com [209.85.221.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57B3C606A325
	for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 21:12:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57B3C606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tGRNYV2J
Received: by mail-vk1-f169.google.com with SMTP id 71dfb90a1353d-5f02042fd22so105502e0c.2
        for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 13:12:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796937121; x=1797541921; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=hvLaZTsi0kGNdUkb5JP5oywJvZCyVxGzxjpSCI0ly7I=;
        b=tGRNYV2Jixzh5OC9OQgipeGzv475LFtgW4fg33cGET5PQlTOvRP36Mw/swAOIUi9Qn
         WxhZ50HKpNMxAv+htZrMucLQnqrbvbLszkC5oXwL5aNMpPPQH41jst5KidhIzjsXCPqX
         A9rBLfNYKz8pUtFHb7pVj1N29wo4qN7mpsSvXbS/hTL8f5Ln5GeZy4PMTG+7KvK2JZa2
         lB210zrHjRdBndzX4llihO2yNCDmk5jiZeg0lbzCjDmY5EuzgOCNMSsjnTMRJW6GYqcf
         DNKmPPl5OsrAB7/VXMhdkviqFz7JIFCvyoOvWPKpQmwgRUOImA8D4+LuKZGmnOX9tA95
         kNgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796937121; x=1797541921;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=hvLaZTsi0kGNdUkb5JP5oywJvZCyVxGzxjpSCI0ly7I=;
        b=fnXY0W5v9mLb9Akwdarat78H3LQtD7W4KztRYFWxLOmDhmGkd3uFmAHLJj3hpc5JuP
         9HoipsNQxlY2sPI6vczH8Z7VfJCrp3+OVVeJPiyuWyBhGp5tLaAcdyG0Dk+w2j4M+zv0
         cdlDxnNk/A9E+muzuT7GIx9CRwKTzb1NRSqsPphmx9mRCnTHTwh5+pvKAMywYtHY80lW
         MfUv6Wb73hgJljhJRr+eS3urUZS52F0RFqtwWqWqv0fLRbQVE/GBGYMD1RzP3uNo59mC
         u4j4WzyRz8avwpEPLSlolqWmAYhy5tjnp5jnzRrt5fASi2Em7q26sQQcdfGxi7k7oO4b
         6eGw==
X-Gm-Message-State: AB4q+uEEWsGnIip0NizSsDIInqK/8dNsoWh2rOtnufOEdszjNG7gNHfi
	jE1OYSbeRNroS10/zcsPZeIZHgIff5krQ3veYt9H5l4o3o/f/yo9x/fsopkz7k3w
X-Gm-Gg: AZFdTZcuAWMg9ufzpWxzDg0Z9LNvU3dnbyo80af1oDjLe/OpjJRczU1ZC4Eil+8NfQs
	j5vfrnSy7pdGj6C/L9H4jmUGAccU9RB3/Kqzjg7KgbgUCNxmORJp2S+kwmQ1WisVUEwyT/4o4Zb
	rlm18vPrJO9J5u4HK5VQM1TVbg1hzmX55JiOyyfTM3CT5MK5w8eMqMGIQJa1Cbm4vHGbX9iJZ4B
	B9RGyqKAQgq1ocYP9Xa+fCkaOF0D96Fy9qPY62UsOhZhhbYgSzCKAAQWkhlXTy9KUrU5Wp78jJd
	9lfIQvFYgfuXGExmBAUIHxmGveqe5RpXaQknoaDI3Y/zi3EXFl5yKIxXWC5ZgxJvDD8TaaMpn7G
	t7pWVNrkoMMitl7u6Jvg5Htn9ZOaNCnmVqiwjU1YKKVTjqQPpFo5it6noxgmAbCRI1VMxpVl29Y
	mXco5XV29VGveYIDODtACFKgkTvp1xZ7GZCgQcECflws5plhgcQyTxJd1KMl6+KEZmu/k/KxHZ/
	0kHYdU+5brRngamI7T+EGTjOfecIPfZhIZ4mX6oJO/Teq9d46IM8T2/ax0oAwTBQOhgreMii5MM
	8H1xMVpuxF60bVu5KQrbFTvt3FAIlpf4KGiN1fZlC9liuN6vmii8ZtXS6XewB/S8aXcgWjxEaQF
	iH1Dk2dAwErYHHTwA2avF52SBwdX8fBpBlybsJjtEpykYRufCG0AHUdo=
X-Received: by 2002:a05:6122:1799:b0:5f0:d6f:75a with SMTP id 71dfb90a1353d-5f06749304amr690153e0c.2.1796937121261;
        Thu, 10 Dec 2026 13:12:01 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f068d5e27csm22509e0c.14.2026.12.10.13.12.00
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 13:12:00 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v3 04/39] doc/functional-hog: Document mouse and discovery test cases
Date: Thu, 10 Dec 2026 16:11:12 -0500
Message-ID: <20261210211148.3821870-5-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210211148.3821870-1-luiz.dentz@gmail.com>
References: <20261210211148.3821870-1-luiz.dentz@gmail.com>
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

Describe a HoG mouse sending input reports, and keyboard reports
received while the HID host is scanning for another device.

Assisted-by: OpenCode:claude-opus-5.5
---
 doc/functional-hog.rst | 67 ++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 67 insertions(+)

diff --git a/doc/functional-hog.rst b/doc/functional-hog.rst
index 5980f32575ad..fd5bf2ecfa81 100644
--- a/doc/functional-hog.rst
+++ b/doc/functional-hog.rst
@@ -203,3 +203,70 @@ test_hog[sci]
 	BR/EDR/LE 6.2 controller. With a kernel which only issues it as
 	central the test is marked as expected to fail, as the connection
 	rate is never changed.
+
+test_hog_mouse
+--------------
+
+:Setup: As above, with ``client/scripts/hog-mouse.bt`` on host1, which
+	registers the same HID Service as ``client/scripts/hog-device.bt``
+	but acting as a mouse:
+
+	- Report Map (0x2A4B): mouse with Report ID 1, i.e. 3 buttons and
+	  relative X, Y and wheel, 8 bits each.
+	- Report (0x2A4D), with a Report Reference descriptor (0x2908)
+	  ``01 01``, i.e. Report ID 1, Input Report.
+	- Advertising data with the HIDS UUID and the mouse appearance
+	  (0x03C2).
+
+:Steps: As steps 1 to 6 of test_hog[no-sci], then:
+
+	7. host1: ``gatt.select-attribute local
+	   /org/bluez/app/service0/chrc2``, then for each report
+	   ``gatt.write "<report>"``: ``00 10 00 00`` (move right),
+	   ``00 00 10 00`` (move down), ``01 00 00 00`` (left button
+	   pressed), ``00 00 00 00`` (released) and ``00 00 00 01``
+	   (wheel up).
+
+:Expected: As for test_hog[no-sci], except the appearance of host1 is
+	reported as mouse, then each report is notified to host0, in
+	order.
+
+test_hog_discovery
+------------------
+
+:Setup: Three hosts, as above, with a third host only advertising:
+
+	.. code-block::
+
+		+--------------------+       LE        +--------------------+
+		| host0              | --------------> | host1              |
+		| HID host           | <============== | hog-device.bt      |
+		| bluetoothctl       |                 | bluetoothctl       |
+		+--------------------+                 +--------------------+
+		          |
+		          |   LE scan     +--------------------+
+		          +-------------> | host2              |
+		                          | bluetoothctl       |
+		                          | advertise-         |
+		                          |  peripheral.bt     |
+		                          +--------------------+
+
+:Steps:
+	1. host0 pairs with host1 and enables the notifications of the
+	   Report, as in steps 1 to 6 of test_hog[no-sci].
+	2. host2: start `bluetoothctl` with
+	   ``client/scripts/advertise-peripheral.bt``.
+	3. host0: ``scan on``.
+	4. While host0 is scanning, host1 notifies the keyboard reports of
+	   test_hog[no-sci].
+	5. host0: ``scan off``.
+
+:Expected:
+	1. ``Device <host2 bdaddr>`` is reported on host0.
+	2. Each report is notified to host0, in order, while it is
+	   scanning.
+	3. host1 is still connected to host0 once scanning stops.
+
+:Notes: Checks discovery and HID traffic run at the same time, without
+	the connection to the HID device being dropped or its reports
+	lost.
-- 
2.56.1

