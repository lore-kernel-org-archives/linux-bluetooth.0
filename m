Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796921437;
	b=RUJBh1b5Yi6ZpAMZtwCzvWH5eoPy48IuWjmhPTv8hu+19uEYUlfysxaidh/f6iv8jSzy
	 NKYpsVdS/Wy2ht4e4/YX7LkCbY0jiKiM9CsBPm9WeslIsCgltsTV5asBCb77g7bn7ehO1
	 TIj6qYzO5/6o7VL9brVySdORtpOnLvKUlKKPhTpdwWP1hdbchLL8QMU51+LkMypX6wsBw
	 nToqLGsJZ7VQvMwNTq08+hO5nvM1UOB9AMSJGTrhlLmGdE/5PCUmIrHRYpVz0ud4/7G+C
	 Di1eBiN0FaOXXmxDh6rJQkDYUa/BqEqdXiajO6m9Qp0K/nY2GcRp9Wzn6jcE0LglzlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796921437;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=dOEEw9BKyxnKCTb/XLJbg22FawAsIC/oyZhBfLq3giE=;
	b=ZSk88Niemp0CSaFMuQAxPud0onDSAvFfzUd9YYL7me1BiSFR1fyyRZSn6Y7/Cb3nc/po
	 k8SbZH3IMrdhluGovZ6cLu1DQ37QxY9DdtMJSPE6ycN5uGZipqfTonNwRWMJUADLSxvHn
	 Elu2N2IKH+DYrC72EDFOZSQn5/0krd743p01fHu2bivt9iphNPy6c5y65fYpGrlD+NWSK
	 cCEdEv/RvNm4H0svQirC1nIpBJzYxE8SjoiaR7nezH0b0/6m6iYWcDOhsgDOpJrdZKM4M
	 zcs6FdEZCBKJncf2hkEbVwiVZPsF2Rr56huSX55Q5VZUjbNhj2GEKHRn5OW65T6jqvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LxnKjGoi;
	arc=none smtp.remote-ip=209.85.222.52
Received: from mail-ua1-f52.google.com (mail-ua1-f52.google.com [209.85.222.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15744606A33A
	for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 16:50:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15744606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LxnKjGoi
Received: by mail-ua1-f52.google.com with SMTP id a1e0cc1a2514c-98301b325c4so755340241.1
        for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 08:50:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796921436; x=1797526236; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=dOEEw9BKyxnKCTb/XLJbg22FawAsIC/oyZhBfLq3giE=;
        b=LxnKjGoiDu9K4mQJgeHH0l3Fj0winbxUz82LA4Ev2q67zyKWliDy/uIac7VUlfUffK
         o99fRS29hncvXD+Or5wZ5PN4X/i9ITidRBxpVMvKBTZrbYTjZBkUPBZEVqqOnxhuU2Uy
         aX5ezHugyVkddMN8LrWnPJEMqrM0Jpj3PqyjxqUUnOPqt2c545BSLC1qbbgyqrVRss/Q
         lCyQ9CS6whk/B5K7r2OfqDy42F5YeEqpL1svR/A7ygAu2Sz3zsNoIkxcjfaAJmAQzXMp
         uccRi4pYtnzktcpdhrQtf2jLvgRZ6+DMalvRbHgkuJpSilYOb/PuRX0wLHt5INIt+D0w
         xzTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796921436; x=1797526236;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=dOEEw9BKyxnKCTb/XLJbg22FawAsIC/oyZhBfLq3giE=;
        b=lqsLI1OO+Oi9DgMDYV51kBiP5pd6iq+gN/rUFleVMxeAweDHgeZQJUK9aj4zbqVu97
         ZgAWP5mxRIQka20xY00AeOOL+MURyGoufo08aHiBs0P0CxgmACkYyq2s6hsMUSM6ppMP
         9adUziImXrjpDqlsgQWvd2DBIJzhCe/iVptyfqBo93wyjvI3rtPCS7mYmaqYU7HuXyrl
         4VWxZ2y8Jym+IY5D3HIFlp+jly/xWwHOAYRWq9i9uxclWrqsRsLVpuJ/B02kJttcr3YK
         EcxIT3726okd37rJZMAa+xSadXnO2pKpNrJxzLQJmQtNiQENK3/kCn4At5IECGpbEoJ/
         a7ng==
X-Gm-Message-State: AB4q+uHEtW1nEE6qv6fffINFTHKIBHbXKwGcphTMYvSurX/N/sgvVL3x
	5HeALpSlutbGPfc0RpbHhKARXRlhAldRu+KG+cETMlRYISTNPD0C/wd6ToxGRdPB
X-Gm-Gg: AZFdTZcIdlGm/72aNfY55d73098mGJ3eeyVhySpzcnaP+Zzl1+9lEo5fxzI6cWXybFM
	ytPxuxeBsGQL6hT1jmDFfDPzRVxPBNGEi9UMM23o7Q3+yEZHK1e3hbpjk0TU2t+ysnzyGLQLTFt
	DR/THIDwMuJZR5rOXh+sUp47xezli3y8IcRHqDHXtIYMDeV7EaE1AbqKBrt7elSBgVToz8zJ6fd
	Qg9vK+8qC1U6Zf6I+7kx+AsIxLxaD4Qrr4XKs3IaA3oqje8f1VjkZpp8/mx3nyRupn/VkTVoc92
	geuFvA79qJMnj2HASA5AkEYryNKW1z5xQvBrMjvXRYJqaj4HmMSW8j5myf0cHpLBso58iT2w86I
	GcDGRanS3nBtmFDIAqhroGNLok0RNMQSCPJECN9YPnRtUxn0tBb/FUAyhWg1HYoRE0B/HwD/vz7
	7N2Gx5U/9ouRPZSuhyiGko/yCcmfYsnl4NP9a/wREDdnFcEMsMtpc3vGPpbvjjwktYgKgHE7rgh
	gpQisWw7eEvIzLlFLSa2UTOP1n2wnehnDjyA5DlxDTN2rSdrZrnEKbhlPKJIgjDzKrMxQs7GINn
	i0YfK6e++SgWa6sTbGZVsXl9lvdIFX9sTnyuvDcCJS9yMlai6nAgdPhBTJvt0N+CHzP0uVWmv15
	a6xCuDuqHsCEt/s+L8oIwmMHTISrOfuM2PwOpLTbyPcEYI4fTLBycYV8=
X-Received: by 2002:a05:6102:548d:b0:7cc:25bc:3b20 with SMTP id ada2fe7eead31-7db48ec8174mr3958097137.7.1796921435871;
        Thu, 10 Dec 2026 08:50:35 -0800 (PST)
Received: from lvondent-mobl5 ([72.188.211.115])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a12d2cba58sm21141241.7.2026.12.10.08.50.35
        for <linux-bluetooth@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:50:35 -0800 (PST)
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
To: linux-bluetooth@vger.kernel.org
Subject: [PATCH BlueZ v2 24/39] doc/functional-hog: Document idle test case
Date: Thu, 10 Dec 2026 11:49:48 -0500
Message-ID: <20261210165003.3579200-25-luiz.dentz@gmail.com>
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

