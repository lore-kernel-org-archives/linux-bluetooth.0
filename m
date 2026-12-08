Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796749261;
	b=1FYpqRzy6zGFaINh1aXTTy33kUc5nHCqQKWe/ccAslLqLVfsOOf5q8ap0fT8sLPS+y2k
	 kMSWMbUpIOVNPd8oZdDTZcqv8ERRGV53b39ylGS2gYxUhRcMtcumokztwLP0ynKh9ibTo
	 cxHn5IDj2z/d5LAZGGKiD9AakOjTtbSmEE5M+KUcO1TZrg86+Q+OMnaVzAVMsXRuiKoHw
	 K/By8fcq8gZ03D8HH5UqEBMF+Mxw1ZO7PluoQKUlspGSLyZFxuqQhcsbGvP0p4uQClRzN
	 OKNRJFxNYndDzdTcopfj3TMRQ7FJv8XwJfS6N5/gjXJgdGwC9zo9vuC8FreHcuCRzTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796749261;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=OX6JQBrkaBphv1L14x+9dyBmAs6q+2gjmRVP+VJoNjc=;
	b=OhMK0UhxUN+IqLXxDJQLL2ARs15igkuMi2ecGvY6+eTog4tae/gPcOpKqiCPYkTdT8Qa
	 MA1RfY8wFTMl0u++tRStfutG8Pm8GS2kW8m6i1E7J+TSNWhzaRKNdNl1ebP7nFafJ1N9y
	 v0M/wQk3VzfzygDVcfwQwQTBQ0k7oFw8JL7VLOpeosm/rQj4WWa+2/Vw62Zgi+t3Q3h5o
	 hhZL/27zPrfnSTdWgki2HiC9h89QjO1B8tqRCFN27XMom1mKR2nLWe6b0DEFA8o3a4N7M
	 x+HJ10gttif4Fw+PFUf1KK+f7p4iqnz3h3rQGARFlp1GlvqyOo5ROVp2V/wJeAt4SHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AbHORjY+;
	arc=none smtp.remote-ip=209.85.210.169
Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com [209.85.210.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22532606A33C
	for <linux-bluetooth@vger.kernel.org>; Tue,  8 Dec 2026 17:01:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22532606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AbHORjY+
Received: by mail-pf1-f169.google.com with SMTP id d2e1a72fcca58-8e1602a5d15so1206b3a.2
        for <linux-bluetooth@vger.kernel.org>; Tue, 08 Dec 2026 09:01:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796749260; x=1797354060; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=OX6JQBrkaBphv1L14x+9dyBmAs6q+2gjmRVP+VJoNjc=;
        b=AbHORjY+jO3J8BNxUR9/5AGi9W85erBp1IAEJVudjYlHTohA1sMLZjWkYnBgKapT+C
         pMXyvb66DcqSawF6/a6Fec1zrtbmaQ8hiudg9U/hIoIk/CkoYmRgF1OBgMcOYnrQfqm+
         IubfW96q7sXwg8u6xcuYZDkG2W/dkBqu+MbPLG98er2PsNaQ47Ypnrc94TBJXGblhHK2
         UHF/rHXEl6EpqJO3v2HhaUc8zFVY6BRxvz9oC+k9kupksbDxvhEfq2ysD87z34uZjB0O
         zeoubPywfcNHdmehOxibKAqvip4TcgKdEkgzkTu5bZXdj5UQYlqFCRF9j1GGb1aB7TSa
         TxBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796749260; x=1797354060;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=OX6JQBrkaBphv1L14x+9dyBmAs6q+2gjmRVP+VJoNjc=;
        b=lMCd/3rZ9X451fxKkSps6i20UVCBbJ3Oz2T/Rg2HlhXFx900sNtNbYxGI15d9V4U0X
         Yjg2wg7WbbDashFft2cMFXuOK4iECmIoQrJSUbVXWGpz3paSYKDeteAmHe4NjTRVKpv1
         NFQd+LZ02GpxUT6McN4khcLwLejLS4Uq5tUPZus65rosp3J5UGG8Yqtdn/8vdvg1d5cz
         7GGq8idmOwVVJ/Xho0ehjhGkaufhh/kh70H0U5gB6poH/Hk7e0zAJ/Ch6aPOKvWN3ciJ
         YybMlDiyt1Kfdqrt0jjVetXPLyKCqanquVigAFiGwicJ6DDMQhyURHPODf7iLUTwXael
         5DdQ==
X-Gm-Message-State: APuU4Z8xk9u70Z5zaPDchb6WYNISkF41IPpWKmrWYIYn4dFFi/twhbC7
	+qYwPmcJ3uvpTnmQ13jqRirbYUMEXssdGW9JlsFvc1MxQjIsy4bXLYGlYbbgtg==
X-Gm-Gg: AZFdTZcuZe0DvfNn9T25QMFaNYvmxcKRX09VwK2iGHfC/yhFyqAbDzak6EB55P96l+M
	vg8dL+cY6fTQq8uxcdmeE8zYe9SLmzuG64vUKCWKFodx/K7I5kWe9fhNgCqGIcpwxpZnOor9TTX
	kD/lxzjyZqY+hIC+8vVBgZdP76AFFbJCu3hiHmB8xbEDSwcimYd+xJD0NPdc7uhUMNoCtkvy/uQ
	lFqaMd+QSA13DJpOlT2IeQEErZHrESWDK4fcgC6WGQPqhyP+vH3iGie7MoTp3scViSw5gKDmNPT
	OPJ4ZaYIKh4fHu2JkAXWfvx6yGqSYm44mr3gz3OlMcgB5MpEVFBLkS+6zZooTboqxR+9TbO5Rgf
	N9QrNqFnJJXTIKn43FrReAAVZ4C3U7IrUlJYIdG+524Yny3QcfphrCfP+HEGi2ZH/yJipWS7lb3
	wO+++/v1+uiE5CcUr6h4tF3R/DOSLUpWGeFPX89HNfcrdjFToCuvJVoEk14nxclMFahhEiZfRBr
	OD6y4rCbbSPO4dreuwsriqjoGlkvr4ExjeLwIwHEUbTsQHuOhtm1eDmBer4yYHW
X-Received: by 2002:a05:6a00:2e25:b0:8e2:1452:25f5 with SMTP id d2e1a72fcca58-8e4fb2cf422mr160594b3a.11.1796749260495;
        Tue, 08 Dec 2026 09:01:00 -0800 (PST)
Received: from [172.17.0.2] ([48.200.106.117])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4fb7ba51esm74413b3a.28.2026.12.08.09.00.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 09:01:00 -0800 (PST)
Message-ID: <6b1837cc.e1181855.1f876c.0b00@mx.google.com>
Date: Tue, 08 Dec 2026 09:01:00 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============0944467926981178643=="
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
To: linux-bluetooth@vger.kernel.org, artu72@gmail.com
Subject: RE: [v2] Bluetooth: L2CAP: Accept LE Flow Control Credit with identifier 0
In-Reply-To: <20261208-l2cap-le-credits-ident0-v2-1-780a8b035007@gmail.com>
References: <20261208-l2cap-le-credits-ident0-v2-1-780a8b035007@gmail.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============0944467926981178643==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1235462/

---Test result---

Test Summary:
CheckPatch                    PASS      0.48 seconds
VerifyFixes                   PASS      0.05 seconds
VerifySignedoff               PASS      0.06 seconds
GitLint                       PASS      0.18 seconds
SubjectPrefix                 PASS      0.05 seconds
BuildKernel                   PASS      24.49 seconds
CheckAllWarning               PASS      27.32 seconds
CheckSparse                   PASS      29.69 seconds
BuildKernel32                 PASS      24.10 seconds
CheckKernelLLVM               PASS      24.35 seconds
TestRunnerSetup               PASS      570.17 seconds
TestRunner_l2cap-tester       PASS      15.45 seconds
IncrementalBuild              PASS      23.17 seconds



https://github.com/bluez/bluetooth-next/pull/1311

---
Regards,
Linux Bluetooth


--===============0944467926981178643==--
