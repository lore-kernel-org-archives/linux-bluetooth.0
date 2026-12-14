Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797269609;
	b=GTqp291UteFPVorbucbXu4PqKAC+bO5CcpL13EGU+1vVzLouQqJPNoKmpmys4Aw/IUpg
	 hcfAdkUUHU3zQulhgLclJ9uVWZBv9PQSJGzTuwZCtY4QYnWdp4MhsYtHSwu1XYr56BY0I
	 ivEfTzNENU6xUZ1ngcD/pgcscygmk9hPaNfkaiwwVKyrcFFfp5vh25fym57QLTGV7wzDX
	 aTmyHdAe0l/R/a8VrfWc3m6ZZ4VfgjIuwctrPoloNu3gswgEbKKlzHuQOmyNd6yU9clr5
	 1JTbe9GQ8EiBTzMV+CSWGHIHDPeAz26rdxFFRQqzRpfHv5prQ08EBz8eo6WDUmmXONg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797269609;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=dOEEw9BKyxnKCTb/XLJbg22FawAsIC/oyZhBfLq3giE=;
	b=zQlPEkSHxJlyC2yA4xAQXgl0rhSvrQFyceAh8fAsCu0wslBvedf9EDcpUG+HGZW1sQz6
	 4eqcVkyP00L1n/OMNiKcRe49V3wSWBq8PRC9HWhuiPPN+EA+QzknPpDnTjhWNfG7v33Xe
	 iTHXkwn2O1aE9rxIKJXSu7Aa4Izn9CGES/kRyNh6wqyvdrMCVDIHJT88+hpEcyYgJSx2a
	 t6f2fV6KTZ6/4sC59mIKQtYdglIj0VilzoXGGkXxQ1LWN7p6a2Hx7cFV1NAVHbkdw+NC8
	 xswU1IE6Xn3IwWJ413XJADDxBFF7azqhtmqG5VAeGagIX1qBSIGI7vywEC8ygcqFC9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eDD9Tz2w;
	arc=none smtp.remote-ip=209.85.222.45
Received: from mail-ua1-f45.google.com (mail-ua1-f45.google.com [209.85.222.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4650E606A68B
	for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 17:33:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4650E606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eDD9Tz2w
Received: by mail-ua1-f45.google.com with SMTP id a1e0cc1a2514c-98301b325c4so1053395241.1
        for <linux-bluetooth@vger.kernel.org>; Mon, 14 Dec 2026 09:33:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797269605; x=1797874405; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=dOEEw9BKyxnKCTb/XLJbg22FawAsIC/oyZhBfLq3giE=;
        b=eDD9Tz2w0CQCUnxdNpfFjD4tFSs4YolVMpI3keh0SpcP5q26CqrZeeBM/aCwVBS2VP
         g3UIVKj7PRasLYZthA6BFuGz700UmVA91CT1rI32oqRTL3wYeKh3xKmse8mVBaFnZk8S
         88/O6ZEwJnd1a8EnF1IvhOxJ+7VmWfJ1MfbCa0cQPVokUEZQRdlMKknN0oFnT7FRJmM3
         juJEpfxLK29/H40b9RUCWoi3fruYJOdw/ztCGz/CKO9XKGXpQVbjOz0NzVybMmO9K4UZ
         yhMpYMQu03YOeiMt9ChgEzKIjYQZIxQINZtzsz/iJFXYHoksoELZpRkDfAgA89oq2/sg
         Og6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797269605; x=1797874405;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=dOEEw9BKyxnKCTb/XLJbg22FawAsIC/oyZhBfLq3giE=;
        b=dsazDisNTfO88bFZE0b6rocUHRiZyjthu1ClUUzmASt0nltwOuvXzIs+qp693YLLMk
         +WQu/aP8BYbGoJ/HuUy1tYX5CCwwxYv6rdioMSNU5p62WL0Z5dBRSkTP2Ap1BcTehUo/
         Pz3u8qyl0tsUfEfi3JVmSPIES+vVT4ODgRe6ZmiS/fhZznu5s80ySg5WbEyf7XJQV9iH
         q7z7G00a5Lero+8Fy4Hmodfxl7ZrTcG6X0vqvJMhjg+OcSIUutBhUO9EOVfuVLrt2M+F
         aBGZ+MV59OOEYptWcpvLk6xTqMOS6YNjPwFoBWb2znShtmY/cpBJWOUbE3xtpkAL2dtX
         FN0g==
X-Gm-Message-State: AB4q+uGhR5QRxGnVjLHoGz6hp/xyR8vh1q7MDubIKxsUGpsM2eEAqcwU
	MopjwpcRRLf42rwRtt42YC0n7ozlFTjDcO9b5Z36aY5/DiL5c0eDmwk548lOsxFM
X-Gm-Gg: AZFdTZdzUH7na8hcVDHMtPnZv4Wbz8dMCnP2tYCnZFdY4Q/cIDfimrICH4a6StZ9Ddn
	HGojONHMbPqW/zNrN0SB/zDu/Ern/cWMaftMMCT84k82YMst+UMchip3uHviHsrv+VipljMEb4r
	G62RV7XSCcooDk1AwVv3lV46mI/Yo2kMXHbbx2j188I+iHN/XePbznMp58zQMDSuOf0CYyNqnCW
	zcGVOSTAjElSzS5tc1VFGohkn+a9tmRpSJMk38dCYy02yYSG1GseN/Ba5RuPt1qtsh0Xe7HAMDZ
	2o555h8dqSlm3uZINj/Ny5+TNoyQu/AKfntpVkq3iWgF206S+7osyeIEYp3B2mTAVnWn15G883Z
	c949j5FxIfkgzdXXEvXW2qiNBLP0bNS0/JSxth+FZT5skQfnKhe8X02TUuheMeSDpindblKpZAu
	0exSXrwmBplho1iArzVM4d66FQwQEl49T7RHLS2HyeWyDW3aIQDeYdhgHyu2rq0e6UZQwG9TzOP
	/l2ejNFqiO5sv5JEwL8O2nK3lt5oxx/AfOWFfsmxpKxd/I/ncxl/2s/ra1dGP46qHIDKsXSpa6L
	mTFDl61DEBlQYhvrNiSfRjB/CdUFsuEtRe80VUGziDiDS5JkkKqHO+MxAXHwYCvt/1dcL03YE3e
	9qF0qb4Dxv54mup8n6DGmuRmFjsvBCY/hwWETi3u/5tNhKHgdiGwkbFA=
X-Received: by 2002:a05:6102:d8e:b0:7d0:6db8:dc43 with SMTP id ada2fe7eead31-7db88ff38d0mr4173895137.24.1797269605250;
        Mon, 14 Dec 2026 09:33:25 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a1479d7b00sm2152637241.9.2026.12.14.09.33.24
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 09:33:24 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v5 24/39] doc/functional-hog: Document idle test case
Date: Mon, 14 Dec 2026 12:32:39 -0500
Message-ID: <20261214173255.1070867-25-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214173255.1070867-1-luiz.dentz@gmail.com>
References: <20261214173255.1070867-1-luiz.dentz@gmail.com>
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

Describe a HoG device staying connected while idle, its reports being
received once it is used again.

Assisted-by: OpenCode:claude-opus-5.5
---
 doc/functional-hog.rst | 20 ++++++++++++++++++++
 1 file changed, 20 insertions(+)

diff --git a/doc/functional-hog.rst b/doc/functional-hog.rst
index fd5bf2ecfa81..80a2e968fb7f 100644
--- a/doc/functional-hog.rst
+++ b/doc/functional-hog.rst
@@ -270,3 +270,23 @@ test_hog_discovery
 :Notes: Checks discovery and HID traffic run at the same time, without
 	the connection to the HID device being dropped or its reports
 	lost.
+
+test_hog_idle
+-------------
+
+:Setup: As for test_hog[no-sci].
+
+:Steps:
+	1. As steps 1 to 7 of test_hog[no-sci].
+	2. Wait 10 seconds, the HID device having nothing to report.
+	3. host0: ``info <host1 bdaddr>``.
+	4. host1 notifies the same reports again.
+
+:Expected:
+	1. As for test_hog[no-sci].
+	2. ``Connected: yes``.
+	3. Each report is notified to host0, in order.
+
+:Notes: Checks an idle HID device stays connected and its reports are
+	still received once it is used again, e.g. a keyboard nobody types
+	on for a while.
-- 
2.56.1

