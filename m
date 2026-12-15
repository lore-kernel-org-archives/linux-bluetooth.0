Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797358540;
	b=FnW6bg25aGp/ZgYaMDRwzSp2umuIXDBrss0d4DwaWVVYvfHv1reOnnELje/1Nywvot7o
	 1nYR6kVq+e35Yx3bMxvzTaMxX68Mvag06GCrQNuPh5JfvyyNDY0FXVAFgoQl2RQI3uWtt
	 7GPOu4nXP7fMa2SUS6AN9i3w6D+ExIq33Tbi5/TDfPXHGypn3nTiqD1sXg120PhQOMk6D
	 FD3g8b2aw3XhVrEsCPg0x6tZVxf7QUOb7OzWfzCYFW2f1KhT/cfqXKTbXAD5u7HHoRoQ/
	 kDHBzrUwM7K3jzC/PTMzXh3aXCLd9qVulUXPdhH0VfpanC6PSNdR6Td1kJv1g0xas5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797358540;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=HIStQ/rBQ5WAjeafhkKdm1MIFFurauTEvYE9ierSgVY=;
	b=EKUUjsaNTUE/L8wtVJWRxjU9CXWxxs7dgiylmR78suQJQ51GePkc01yPe893G2bTIMvo
	 3Ruqp+F09WzB4U9R1o93al7gEQPDXXCp7jN0xwZaDk+f5M5aPFGbfOmuagLIlnWCx1cVe
	 83cb6KQrWE5LQveXC4d9FKGFR8CNBZe93xyE2dfqZUGgulOdDIuiERE/INaAV4pIbfBMT
	 0ZRtZUojtMweoZ5bCuIXCTq4F1C6pDzjE2DZqECYjvyB+IVcUVet7DD2QALY6PtGpe2h5
	 a6bIuWOw2wE5qjmm2adG85K7y12uY1mAK8SzwAvJ+oDWTO/7l+OgyYmDv1jdTmm4RDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="thH55/ll";
	arc=none smtp.remote-ip=209.85.221.182
Received: from mail-vk1-f182.google.com (mail-vk1-f182.google.com [209.85.221.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B709606A31D
	for <linux-bluetooth@vger.kernel.org>; Tue, 15 Dec 2026 18:15:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B709606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=thH55/ll
Received: by mail-vk1-f182.google.com with SMTP id 71dfb90a1353d-5ee36376a0dso540635e0c.0
        for <linux-bluetooth@vger.kernel.org>; Tue, 15 Dec 2026 10:15:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797358539; x=1797963339; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=HIStQ/rBQ5WAjeafhkKdm1MIFFurauTEvYE9ierSgVY=;
        b=thH55/ll7pDOQn3P7rucAuTbVliFooQHZ6Sn11WVwj9VGreZ5SS4GCY+4xmpUfUk4h
         IgNwL+HVtP2Nc5xsZ9A+ZT4HGnJ85cqfiYwUs4XmJ1ZFu5FJghYlCMbWD3XsTILFSv6Y
         GmkKb82ea4CdsrGOZAYC1Lpl22rUNEfM+opwYF0zUdAPmXmw/jSUkRLyN3rZuxhs/OoJ
         xq/2FU61eBwXOny0o0du7BJusq1YbAVjp6hw77vAEj3D7HSbnEFSPL2DnTyYP2VrwzQW
         r7WiYYpZ5gJasY9VpblPt9ptsFPNbxLnTOSPmdSc9Ke1KHoZFibcJtjiCRnoZZxJVeOu
         fepQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797358539; x=1797963339;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=HIStQ/rBQ5WAjeafhkKdm1MIFFurauTEvYE9ierSgVY=;
        b=cq1qgGs7w3bn+y326yxipispKehJjVkTrWbamSips0GoJp2JFQ4OhHfmsdOiRPVugx
         BOvSr3QJfwYZs+o0cRJxEsbJyZzMBp3kU4GDgFGR2kxsoqgCC0zgymfG5i5GXSE7+yCA
         b3zaFRO1/1jqw8rzsWiQlOw0xrMUDF6d9z0qz8iZC8UnHbEk2b6z5TxxBgK3JNy7AZgu
         UkPPoDZXjVTVkUSJDhIjqk5I7sPrukimkioAhQGKJgHMXS7zM13P4PjB5VXKWiq/3PoZ
         QVfaK/9CKYFhjuvQq6de9ubLLMofNM6FTD61liiAVqB9EY/OBrZsVUqYm072SGICfZI5
         eeYw==
X-Gm-Message-State: AB4q+uGVk9FuRQRIyMbNu8Lv0D2CK9JnHkSbLmBocP9bAZ+Qd7cTggni
	/01nRubqs8iN4IOZTvy6DO59VAZrRRWW00Nq/xocrnq/BSGXKFmNG98EwdgPBFr5+pU=
X-Gm-Gg: AZFdTZeHrNdsY1fX7A7qO6osYompx4R6WVGvQ9xVpEQU5k/SYc50bOFTdrbwRfm5PbS
	9R3l4OCmzKo4a1Jlem1ab/yBgdeQDx9q1/xsmTTyYUXnwTvS+CMND/mPKY8pSDK9tkA9pibPNaz
	c1K6dRZoN6faY7JNLUdt/fieEG1GW+bfTx36XRoNv0W7qvU/RvGxfy+uFqjc5AYJ62XVI0oHRt+
	Frl2WbO28gVDDC8cyhn0QfNqwsboiKh/1qNa1/iY1xF+BxOqXXbrgRcblZzfv2+jPuc7GuBAkzu
	quCh/0ji8vHciL7QUDCdUuIgQffjZpDIhi+koHAazhCq9njVfle242JY2JXugnJpizBU/ZY+jls
	i9e31n4HXfqCkUKIpS0dNFEvk5dfzcttIjSqgrJn/b8CKdx9NvTdMYW3NmYlDRr3ND4Wd7XQIgU
	FoIV76KtX7OKW3bsEGj5pOTQcd+0Nedk3/GKXUYyOZhdIO0xQOtEvEoSWH+xMKzshXZi/oJmECt
	rTm+gvNoJP3hzkZHleHRqn9p3P6xiqfivoWGAPUi7BvAEeIuIjZ/4jXzBIoR3Ml4hiUEsIvGV4P
	UBZXSabwsu5qKq+QhGZFC3alfnk0CrUU/1LxEE6h5tgsXTdxYw2qczy3XuaKC1YxGWrDxpdiGP0
	U51+DxkVTFZT3pHXw3POpT+S7h9bszi/gK96O8i/z5EcGM6iuzdiLdP4=
X-Received: by 2002:a05:6122:e443:b0:5e8:c908:d60a with SMTP id 71dfb90a1353d-5f1ab69bacemr517128e0c.9.1797358539297;
        Tue, 15 Dec 2026 10:15:39 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f1a1b357c2sm738982e0c.17.2026.12.15.10.15.38
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 10:15:38 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v1 02/13] doc/functional-hog: Document mouse reports during inquiry
Date: Tue, 15 Dec 2026 13:15:14 -0500
Message-ID: <20261215181525.1730655-3-luiz.dentz@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215181525.1730655-1-luiz.dentz@gmail.com>
References: <20261215181525.1730655-1-luiz.dentz@gmail.com>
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

Describe how to verify mouse notifications over LE while the host
inquires for a BR/EDR device.

Assisted-by: OpenCode:gpt-6.3-astra
---
 doc/functional-hog.rst | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/doc/functional-hog.rst b/doc/functional-hog.rst
index 6697a22f4e17..1ec82c1887c2 100644
--- a/doc/functional-hog.rst
+++ b/doc/functional-hog.rst
@@ -271,6 +271,25 @@ test_hog_discovery
 	the connection to the HID device being dropped or its reports
 	lost.
 
+test_hog_mouse_inquiry
+----------------------
+
+:Setup: As for test_hog_mouse, with host0 in dual mode. A third host,
+	host2, runs `bluetoothd` with ``ControllerMode = bredr``.
+
+:Steps:
+	1. Pair the mouse and enable Report notifications as in
+	   test_hog_mouse.
+	2. On host2 start `bluetoothctl` with
+	   ``client/scripts/gap-discoverable.bt``.
+	3. On host0 run ``scan bredr``. Once host2 is found, send the
+	   reports of test_hog_mouse from host1.
+	4. On host0 run ``show``, ``scan off`` and ``info <host1 bdaddr>``.
+
+:Expected: host0 finds host2 and receives every mouse report in order.
+	``show`` still reports ``Discovering: yes``. After inquiry stops,
+	the mouse remains connected.
+
 test_hog_idle
 -------------
 
-- 
2.56.1

