Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796921419;
	b=cCQHgH9+aDh17ZdI/Eir/Tyy5AagzKnVXFOLVE+0k/A6UjFajX+sNYc999zLpffTgEvM
	 zditUTqDLGIL9OJkOK6uof5jcc6OiB0MyzIXHtwwnJxQBWhZ0S7DaAQyaM0BUm5AIgebL
	 U20fML9C4ouS2VpCnFOL1tBzQyotLnUiyULcGDuofHId9yQA9/lNC81E/Z2GQ/06CYxWM
	 xw0a6obj2vRnCzNtmpVwfUGfqwIDuxv30XOX9AWz9IdJRajWA9an8P+U095S3P+ok0WoG
	 S01SHbn1AX8Dz29pSsIae2gJOjxc+SB8jQdFzuf/OizFOeS8SHIsHuZacwYSNh+hjHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796921419;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=hvLaZTsi0kGNdUkb5JP5oywJvZCyVxGzxjpSCI0ly7I=;
	b=CfsPNPKpUrrx3h3p+SztqYpJMRPsjchBRByW36t6SW78utKBFmB/yp9zTUMTZDPtE7pN
	 eNqLk2daJZNZrvrxnVHLb99E1baJ5FPRr12rXBmD+CgGHAoIyNOeV9Wf2l9ObhXnDSVnF
	 +v2caV51aHdA/EzCbY6nAf8//rrdBywMIyeCous+UU/a3HZZU0w54wwPkH+uOGqV5ZLzK
	 te5Tq3PVGazjsPDuZ05K6LQsJLBcjX/fAgvuMcfjRvcX6DTPzQANNmbBjz2gEKvCtssAV
	 aCxo3rUGe+jUYTTjiPhat0F53ux7IEtIwRlYHsIuehXG/1W8KY084DpGLGiABuFbrFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EiGYzWIB;
	arc=none smtp.remote-ip=209.85.221.172
Received: from mail-vk1-f172.google.com (mail-vk1-f172.google.com [209.85.221.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02EB3606A687
	for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 16:50:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02EB3606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EiGYzWIB
Received: by mail-vk1-f172.google.com with SMTP id 71dfb90a1353d-5ecd9a400cbso533998e0c.0
        for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 08:50:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796921418; x=1797526218; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=hvLaZTsi0kGNdUkb5JP5oywJvZCyVxGzxjpSCI0ly7I=;
        b=EiGYzWIBYDMvfCoWrPCNyaZdMvg9BBactw+e6DrU5p1HGND95uk8YYgUFWUq9DHG1/
         BkkA89s0EuofhDaPl7X2GGATGUelCxhTwhoNNJchcjMkH48gRawDWuURrl4Ug/mFzEBt
         jtFME1JH57qusYhT9EdNY3dLvLA1Z//xf00Nt/Fh83h5VdH9Hiq52ugxdRyUYdsLMKqv
         sn3NEO3ypGV7BqZgH/k09QA8WMWxgzrepNK6zV1XkOml7YTXDv+UL9vnDcFDuhvu0cU2
         6niuKrFEhbftVrBW2dCD4v8iX2FYxXW//lx8cKtRFaS89G6bGkqYH8+0y0HCZrcf41h7
         dADA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796921418; x=1797526218;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=hvLaZTsi0kGNdUkb5JP5oywJvZCyVxGzxjpSCI0ly7I=;
        b=zQPeAJdGVXXPLdi1d1z4butBeXi1oJSdzVCj/TgGsWZOS8DMtKV4fMOECuZKTs0m7L
         omq9ww2fSrgwS5BP2amL4Kun3RQWmVA4AwIi64U48Cjff2V67qRM3RvfY7iciSuW7Xck
         QgjbUcqVP2wNCJPIk88qBeu2cU14OQcSoLA3lsjbrHax9vmM9bX3EaPdnsvHnHqVdmbX
         vp2B1BnvKVSetzNnnaBbbqk1nV23MKrI1n64GCS6mWwi4TQ+FZXA79Z4PSmjGV0IVMhJ
         QnH/FragKbpd+4azGkuilMKLr/fHdT4iAVKnFCAUibblPmJu2IUGX3o5FUFLz5hma+4C
         jfhw==
X-Gm-Message-State: AB4q+uEmubeG6RD9FlqGPUQmZ4ql1xrJUvARfWULIAb2VyZQtgLnFG0C
	gO43aHbkAXqVh8QrFynYJBXLOSxzyjfvXEFIjZDRQXMWxj7WI0smekbR2oK9t1Rl
X-Gm-Gg: AZFdTZdOpqCtgONu4Cn4HBI8oru5P4OEvYx7JwITd35kLsMvGfV3VZ8wzMhlfW++2QG
	fOymmpkg6+i2/26/Z9uHCYewJgIVh4TEKvDLcwWxvKWu7Fhikjd7oxjFzi83wyr8O/rP6gi7Me2
	07/47wnmVMgPpwlJtS8VNQjMBGLHZWwhFofgzXpubj+744gI7YUH7C35PX8aZHdjDG1nL5nkVWr
	Pbds7Tt3GcGcLtkl5x4bGd6csERwYA4+S+AKFFklVafJlEgJPIYOWYsHXo2HERXCa1/zgvnIo+x
	gDK2J158fEC7pthsc6qFWHy8Etq1eY6t4MlpjCQpGxKeNCi6rZ+p+Pn4xCRkdlrsEcQNWizhzd/
	iO0G3hb6pRvCyDlLwvMpuTFa5L8I+IiZCT8cSKLlxx87sVCIGhn1dsBTWbZ+69OsT/jdhE58wJN
	tx6rlx0qTTvdWG/1I6BS3RzpzkieNDADOq0ee9vAvWK5mkiGD/qk5VfT2tPbaDjStuydDSxU0Xp
	9bBiRqn8NLCCy4DoPfaRJ/kIVuvzkDkPzroyn1ixX36ERTY0EQ8OYUizjJGwrTX5p053UdFJYvr
	Re5Mf6fFGI7C6nahO1XuxtBiPS21o9Vpk8ZhEpYG0f7EhHXLPbSoYtogPThz21XhN3ITF2y+i7Q
	aiZ6RNkxi+0TvYGL3CDghHxKcQjA98do+ZyNCw0YL7GFC9I3iAqgFtF8=
X-Received: by 2002:a05:6122:3b89:b0:5f0:145a:1b5d with SMTP id 71dfb90a1353d-5f0532d7230mr4005054e0c.8.1796921417605;
        Thu, 10 Dec 2026 08:50:17 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a12d2cba58sm21141241.7.2026.12.10.08.50.16
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:50:17 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v2 04/39] doc/functional-hog: Document mouse and discovery test cases
Date: Thu, 10 Dec 2026 11:49:28 -0500
Message-ID: <20261210165003.3579200-5-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210165003.3579200-1-luiz.dentz@gmail.com>
References: <20261210165003.3579200-1-luiz.dentz@gmail.com>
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

