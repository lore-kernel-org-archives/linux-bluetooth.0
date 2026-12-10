Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796937020;
	b=ZshAZan0W/HusuyoDWJYsQdZPfgl1mu5EeB06tsk9hzSHR08f73s+bCX3PbdtRt1Z/fs
	 m7/QNgXYXFq7+HtkSFN7TgTSMI/XbkiF5LqdOy217px9jzuQtbDyhaXxOQvGsbZPEuI8/
	 AxlGUYjYCG8V8VFyseop2+Q/4TvD0k8gjZWLGKT3gKMiZbJzcCypCyyLKfohsQum0rOKI
	 gKfKhnluzvi2s7t0aqd8vrgy5eZv6FkH13H5m8L+/o7OvtcqY4DFkWud8HchqmBY188/N
	 irSwXiENCzIw6TkzZ/pKt5m86E0HVhbbTr2ESBR3CZr1ifTVnZkK0m5MZl0h0lr+pKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796937020;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=X7GGMPjI/NhModXntJ9QPvBq7A8hAHyO1dKa18/eF8I=;
	b=A/+fQ5pGDCsIqvJggTNuEHQzXp5r4NyvzIGzaiYnOEQzzstKju8x/qhAj5nQAi03gx/l
	 8R6Q9T4083+wyiAbycQn5pg6/aF0eMWJGPwk0rSj/fo38WCuYohSgtbkoKvwFTZ78F369
	 HN9g2UGtaOmbe11wda4M9xfJThJRxYbQ7wGrhhaM58sqeuiHzV3mV+LBnrRxaIY/W70Uh
	 QM/5QsliWmkZG4kjoOW2i4cxqL264ZZ0UCTMFbYPI8FlcGIKivA9eMOALYdgSmMfdl7YS
	 /1LaM2Mho/i1iw5bdJLpQQJeZVoT9Fn6lCgXJHi0Tlv7werWjsW5dW4rZsbuwzv4W0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZmVT8fh6;
	arc=none smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58685606A31D
	for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 21:10:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58685606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZmVT8fh6
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1b5ffcf1681so396384c88.1
        for <linux-bluetooth@vger.kernel.org>; Thu, 10 Dec 2026 13:10:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796937018; x=1797541818; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=X7GGMPjI/NhModXntJ9QPvBq7A8hAHyO1dKa18/eF8I=;
        b=ZmVT8fh6B3KtSwxu/9ngIygMXO4qlEWGsgqtEo5osH4PkafjMSwfzsj7sJhbhXMmo1
         AcVOVhkNasD9U+wm7UwbGUVJNoAESjtIAt25lxYYKQyuvu5K5cz9cdyJ7hh4LYJ4SKOp
         vM67T7ejUOVDYLVJ2KbPoXpBzI1/3/7GsYdsIW6JtAkdxJ++vmnTH+nffcWfA5PnG7s+
         aigQNUpbH8p4NCoZV235GzdU7GOIM0kzEUiXCczKbCJngz9Re1GnfxmzVhju+hLmyjmA
         U3CnORfbbxSSqyPORQYRyzPwdRyHlBfSI2TQDiv+60NwBFU7dRKpxmP9ZKsYXnd7Nfuw
         N/Iw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796937018; x=1797541818;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=X7GGMPjI/NhModXntJ9QPvBq7A8hAHyO1dKa18/eF8I=;
        b=gZDp+ECmosx3S0kGdV/w+2U9H+UTxGdf9heUzVipONSHA6yxKtqPOHvulStGO7BZaL
         aNfZqypi87DQh9O4drAVOrcn6eJfGZohPOgaFAuBVzIXmfULbfZI+lwcwY6Cy+PrS7TN
         XKu4BFuf3P4dfXGUnXLn7l32Dos9D4ins/ZxSkPAtLHS0FTLT8Y7Y7W+sSI4HsWXvXeO
         6+v10jv+8GhyhxstKzT9wo7MYsyMeUSH7rWaDWHvOj1Lr4Ov82YDtCI3NVROtJfEC/6C
         mTjyh3lytfGypmLh8h5Nr2y5GQVmvZXznI8Yl070IINohfFYWE9m/hrYgCnYiDdRELss
         WnQQ==
X-Gm-Message-State: APuU4Z/I1ZoZIidAsOHi5JWjE6GDWhU4rrhA80oasmx7/h0t9D70uH3U
	YP64TC7CFGrSHxtauWAMSrZEeeFZoppcK8x14n71TSg2SmSv46HmM5eMAMFHAg==
X-Gm-Gg: AZFdTZfyDj9mIEislbJw5/5O8tnABdd7N02fZ2Hn5RM73nGHiXzLg69PoJVUQOCJKDI
	C7I02EzXvidxtyWBSJZ/nxSNw54/l6jeXzYCdYbIJL1zT3fdoEnLsVYqN8Qf1ezfMxwIBWQU+3t
	2h2CHCz4JjgrXOUDFr3wyYCtSLrii9dXzsp4d1HFsnenu59C+KScXBSoJ0q3CWeNNdVLX6peTZo
	3tyWMw/O8JelhXJuMLRBwfQWiyj0Q/csP/KuHhtyfT6yXl9/2oCvgjID9RwXgbud/NzNTLOG0yZ
	l3XEne5Wy6Z99Am4FKqJMixk2IpYzGxdtsZgaIt5rHUh1Yxe1GUkjgSWZRu8d7/lx8w9TRCeWfB
	0ipasz5uO7jzqXlzdclz2q8mu6meMoTnZoI1H93vhMUtsMQMnQQG2eFUHidcDbqIbxUGS8gD3d0
	mXdmd+LLNWCXtJdeSxAPeRQ2WZavO/QM7Lv5Du/9AycthXQP3xQ5t6iHyXSdFuUHJ+Qwi0wnAvn
	VPHef9f7S6lYXBTValk+NSSicHG1QL0yXhRLi+ZSI1R/6ihqRTG5i/o2jkRnP4=
X-Received: by 2002:a05:7023:c9c4:10b0:1b3:a89c:c456 with SMTP id a92af1059eb24-1b614d7674emr611774c88.6.1796937018261;
        Thu, 10 Dec 2026 13:10:18 -0800 (PST)
Received: from [172.17.0.2] ([68.211.146.25])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b6168cbc24sm429599c88.9.2026.12.10.13.10.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 13:10:17 -0800 (PST)
Message-ID: <6b1b1539.ccc6ed06.1774e2.ab5b@mx.google.com>
Date: Thu, 10 Dec 2026 13:10:17 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============1454132994096738658=="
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
To: linux-bluetooth@vger.kernel.org, luiz.dentz@gmail.com
Subject: RE: [v10,1/2] Bluetooth: btintel: Add TOP silent reset hooks
In-Reply-To: <20261210194453.3777417-1-luiz.dentz@gmail.com>
References: <20261210194453.3777417-1-luiz.dentz@gmail.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============1454132994096738658==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1238987/

---Test result---

Test Summary:
CheckPatch                    PASS      3.75 seconds
VerifyFixes                   PASS      0.21 seconds
VerifySignedoff               PASS      0.21 seconds
GitLint                       PASS      1.01 seconds
SubjectPrefix                 PASS      0.40 seconds
BuildKernel                   PASS      31.35 seconds
CheckAllWarning               PASS      35.01 seconds
CheckSparse                   PASS      38.49 seconds
BuildKernel32                 PASS      31.19 seconds
CheckKernelLLVM               PASS      32.51 seconds
TestRunnerSetup               PASS      754.22 seconds
IncrementalBuild              PASS      31.76 seconds



https://github.com/bluez/bluetooth-next/pull/1341

---
Regards,
Linux Bluetooth


--===============1454132994096738658==--
