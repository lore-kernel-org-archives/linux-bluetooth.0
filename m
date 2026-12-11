Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797005877;
	b=julqS0EqgRKsMa9oUxryLs1ee6LuZ1mnedTac+bgT8vrdLaR3lfYLJR1+nKErISRGISd
	 tar8ksgM81ICZiJWOvU4iOs6tNHhL9rUyggorB6O/baQrfKz2k+Dmm9Aq2kDFng7BTq7Y
	 rA6RZdUXvf47v9cuA626Q9pX2Vf0y/MI9FpYJ+Ecgvqy0K84ULneXA4izxF4yK+2xx/9X
	 15F9T++6KZzNPwusDVEL8/pM+Daiyi/h3ev79OjasiVzA9y7HImKcQz4xJPg0sst2sa+R
	 bWnORYMCMP35Opo4jqbcHAZdn7tAmRqmuqmFMRFpegyfJJAj22usJsfcs5keyvTUCNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797005877;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=hvLaZTsi0kGNdUkb5JP5oywJvZCyVxGzxjpSCI0ly7I=;
	b=A4gXIBZ4mBX64X1wj/m8gTpfwU/+TzTrnuiYI8lkAhKJk4mZ6qIWCyGgPaXVKu8ZEhDO
	 ihPGRA/7pGJKoBTvJOEqlqMsMmWhto/VOeOlC9INJlmd/4U+MP0+HADjyGEo3zcX5KHsg
	 v6UdRezmLjzmgHhmxgpkT1H51+Rfe47srNbJTW/5/KcaHdXiGIELV1bGp4QJS5yWDB21V
	 NSvDWxSkqGWm2G1tzve+/kr5D6YD2x5A3ubcrrBPIXf8S6ECClW8AhyxM7eQ0Xqsk0WZy
	 swh3g63qInBB9+LOAsmBiiYmIOCGwQDz7nzC/uCZn1vnxwDrhaajinVEYu9ezI/Vfrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="e9YAi3/F";
	arc=none smtp.remote-ip=209.85.222.46
Received: from mail-ua1-f46.google.com (mail-ua1-f46.google.com [209.85.222.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 802F4606A693
	for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 16:17:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 802F4606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e9YAi3/F
Received: by mail-ua1-f46.google.com with SMTP id a1e0cc1a2514c-97ccbba8e86so287862241.3
        for <linux-bluetooth@vger.kernel.org>; Fri, 11 Dec 2026 08:17:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797005876; x=1797610676; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=hvLaZTsi0kGNdUkb5JP5oywJvZCyVxGzxjpSCI0ly7I=;
        b=e9YAi3/F7Irm5E2X9aEf1muNMj5oXVqcTwrm7v6tU0+HvmgR8nK9dhd8VLe+7gwHIJ
         WKqArmc2DLDIeVjBsn783zY3fdoWZsFjET3eK6flDfw0L2d9cnp2oAGr06AQcgR1+O8Z
         Ojrl04WSnufFbFJ8jkx/Fqrt3vG3xpwWk1c6GkJ6vK9d9JXYP5pOm9egId2hXLyosViL
         3qpb0Zr8sy8MZHrcyHLnf9LZhNJ2tbk5bqyzwioe84AmFpVocTwkRD/Og45pElscvjl4
         X6VJOrjrT4EhlBu2OGTE6q2XDpgSohUTSC477nS46sQtion37u6CC0c/jFoxjSBbXnsI
         kH6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797005876; x=1797610676;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=hvLaZTsi0kGNdUkb5JP5oywJvZCyVxGzxjpSCI0ly7I=;
        b=JKczmE3ESY0gBn5ye3odv/2ERdSBac++c0ahvvmrzG+HaWdxtjs0Nylj8deoaoIPCh
         XcNwS0he8ibt1M+3GlafOcmLvzXPs0jsOxzHXFxs5NiHK4ePnrlScuhWfYoRenuhpsW/
         9kMIB0XOxp0h+6XrWoRdj9ULTCC4DRCKcfwKQZfPQJ6+Pqu7SpV8fiF9wZ0UZBixuSJd
         DMPMI0K1VBVzUxiKobCB1qt+gdgdAiamLEonik3QUenf69UudubGBF47oa7Vtk7Z818O
         Cmap1uXtVTphA9+Y/8I8QwMH3lQoVMs9Uz/UKxBGsujhONXstc0yMg/tL/BnwQv2iwUI
         hV9Q==
X-Gm-Message-State: AB4q+uEf1QTPCfS53tnRdQw0NGkEZ4wPq+016YuRE75ibA0luvD/f9Em
	Tbv4s/OAoIagc7J0siCm9RhLtFKqIO6VA/P0gP68UntKqRmMsEfyEbvEpix5ztEY
X-Gm-Gg: AZFdTZftcmgHpYRrGGEHeMnWO1VAWTdfzT9eSOa5QftKifXnoKHMxraqOJ8m7YIBGU/
	d7LMtoItEih4om7Y5ncLoZmi+qiA0r2WT6uA0Qbnj6U5TcxLWYIEZBmUKk0NXtEpWDp037fKdtl
	PfL7lS7CynUcm5eyQ+u+MGoyq5fvt3IeLuwQJsCxAzm2JKY2xiRHLQGoWzK2FVsxm4QXhmV893i
	lO5xiEkJox3ERTCQyVsn4R66Dj6PrBld7gBfNjeatQyNJ/t6BVkUum8Uf80ZUxEtG9s3EQS5e5J
	vZzIzISUk8ShbGAJaWd0LT+BHHBTw2L670ade2dEKh1LiFUtUDS7bYTAc7ll9Dv7Z42gVrBgD45
	stJwZZNIoz2Z+Z58EADfFtyMShDjhs9qgYrflSHswZve05y5pPyC77M3HBibhML4GpW+ZO4kh50
	v8fOMhhX6rFPjbKaRHZhD7D+ud25m2K2dF4HXQmbLfuO1TH6RgGyjg1/gl4pcogeaA8FyjcNcnD
	eyIVFmiakiNdS7kS9mlKcwFJyfWrqBeg4MDnKPc3ohuE0ey1wh4DUGlSAiIhIy0ZewswoEvvYlN
	AB9DIY1BgM9KlyAdjL9BNGFIaT98oE4vG/cI0+NuZBY2bJxyXEPimJcKV4Xa6zAFDbbfrjo3Ven
	CFZ5WqoVqdfcjpqt6tFPTrHtynkcF6ElUsbHd2j4r9V1RxKbArKyxmPk=
X-Received: by 2002:a05:6102:5494:b0:7db:113c:a211 with SMTP id ada2fe7eead31-7db73104718mr2352593137.13.1797005876312;
        Fri, 11 Dec 2026 08:17:56 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7db727854casm1367496137.0.2026.12.11.08.17.55
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:17:55 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v4 04/39] doc/functional-hog: Document mouse and discovery test cases
Date: Fri, 11 Dec 2026 11:17:08 -0500
Message-ID: <20261211161743.4125097-5-luiz.dentz@gmail.com>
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

