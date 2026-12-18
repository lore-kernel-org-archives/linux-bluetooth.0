Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797618168;
	b=wynvipmpb67N7/XGMmjEfWzKhLjQdgZt+Wfl1+PWI5IK96wkP/EiXeLPM47A3rW/kxO1
	 P2Wx3T22adoriHaK0Qbgj36E30ScUbwZ9L/Ruy/vQ4lNERIbSvWcgHxVUjFrquvJZN5Te
	 Mr+I5ZJHIXbV0hcfYBpUvfi7+zX83ZKgbeAqgrp+uqb/ftqobUlyFoiVFmxJbeR0jeZFs
	 pCzR3LljBwxafNwOg9cijNRZ2s5kpcxI1E0qUqKvTLHeZoXvGmUr/C91OTdrDHtoPDhrB
	 EK+g8I4URiOtSwrHJDJMmgU5vFCnc41KgPaGuULJH1QlZsKruF/RlnHLcoiGhykBb2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797618168;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=htOhW9V2f9MmhadiIKsQJ+j4KwgViQ+C+A+LDHzFmYc=;
	b=1HcM5dcfN726RQGFXJW0Wm5vpVbu0FYEuSDfIIDnmDvUujtlSL9IBdE0vtlip2lylE3q
	 P6bYh8P7bWb1GicubRb8Ea+BuOjL4H2I10kdJOsURl6cR3XvQnuKlKJoBSCWUj8F1WyEz
	 Q0FBAkVxq3uIn05shttLVvpfvQrCxc3b2tS+rFhn0SuXQO75WJCalh/QZ9DdW5I4uidkB
	 /lw0M41fICBLdV582RkDxH2t0tluNrwqMzoCJ8OT1vQ6Jr0V/IQuCHZf6fa+1WSBOoQoK
	 4EPFEM6sV1WyQpf1gp0CqC4IAvOeg9wTB7i0/gxVK0mzGdFQsN4Wmf1DuFWR0VXrvMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QHz5qbuC;
	arc=none smtp.remote-ip=209.85.210.179
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com [209.85.210.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92EDB606A32D
	for <linux-bluetooth@vger.kernel.org>; Fri, 18 Dec 2026 18:22:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92EDB606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QHz5qbuC
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-8e8253e8cc1so1092912b3a.1
        for <linux-bluetooth@vger.kernel.org>; Fri, 18 Dec 2026 10:22:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797618168; x=1798222968; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=htOhW9V2f9MmhadiIKsQJ+j4KwgViQ+C+A+LDHzFmYc=;
        b=QHz5qbuCdowrDrPaxMLwRoVdMlx6DToyr2FAtiMNAWJcq9k29EVZ85TijadoM6gn0z
         DkqPIgtyXOPfz1sMfp/aM/W/cWc/OknOELEq1SL7kOotH7YDfIbpmmBxJPVru1Z1wiKR
         pgv9HP7tnmI2s5ieIZZ11W4/0YvurN3f4XVJQq8sXxyUy6WJwr8kQCgqe9egwUQOpX1g
         1iLHZRmFbGwhm8wqT/Pd7ihCnFuRubNMt5hhDxUA7xnkSu7zOb6ugL8oB+7NiapTSq2J
         MHaEA5pkAVjU1Yy3myHBYDHBB+ec5FcIjT7FsqMN6sGpZh9gp1g8EQnuxXFjwE0rvsmI
         nwyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797618168; x=1798222968;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=htOhW9V2f9MmhadiIKsQJ+j4KwgViQ+C+A+LDHzFmYc=;
        b=xDLwsXI/19zeKfl46eTZ/I2kwB3JSs4BPCxgk0GbHUmZ5Q6eo+fhFQ8OrxrOHFRVZ+
         04Zn4QjtQnr2ctf3Eo+/cZMVLm1dAx/WIZS4rIKu+6CT49a8X8UB9xaXHQhMYwJdP8uh
         PLdFSilP6+vbeoSN9D3Cqq4RtM/ezIXDz8RyN9+FGtIUt5Pn+NDBWCnljaw0LzrcckBt
         JP5Y6BQkoulDR7YJ4zBkTcu6Y2vDqI+deXVCWW3eAY/mXx3+K/tMNp10nTZfEnn84Mgq
         jfh3F5MukM5w58lMk6FrxsuHp+n2v4+Yi87kIukAIySolTpJLubMreX+4oMV6UBZFaTl
         LRkg==
X-Gm-Message-State: AB4q+uGT5QNc/ihfjrbFY2WOdJzjK02x8wol124/j5rKhR4rlvlk6/IY
	hiMcv2ejC5V30dzjI+QHwHAN/S1em7P7FRG0iIzGctKiTFdllkdWWAFq0NRsMw==
X-Gm-Gg: AZFdTZcD1YhYgPh7N7xWTPyHEhgCNZQfXn3YMEpiE7XGdIkEMY9KtT+pKeYhzQhiqX7
	Nb8t0g93BObY/SMI6KVMjkoAh/bdqfCQLO9o2IKE1BeUadLbR88n4vmP9M9+JZ5FspsQC2fjdOM
	fA30/yaCKVqYZ+FVsGJkv+JvPmBGHoWzMGQ4iNattA+XmEtiYrAwYRxdkumGYH93W/1jcYL9pm9
	wt7UxSADFy3IGXgwuVjP7nBxxZ7TzhRH0e9bWVIwv9IxALqTTo90U9mEtYEmVphKwTfC9v94xPs
	wWug900Ox83i2eaxZzuZSPcH9I6pPRDjG8sJcc+7X1RPbfRBiPdlBP2uL/1B9wg30ql8ajwbun/
	oLg7Ui1xgQEAXPrOJLkS29dTVlrA8i7gVW7qLBFOPkbpvutPTszZH88esgpsTmmp4x9YNVwwQST
	JQllcv+FVTgtyHcYtxXwpfpnv53eKsWgML2GeWm7MdZ7dFM2cZU6KFgBKYt7U6Q/TFqejXPQ9ru
	QhwkePniK1SYfJXQyjDGo5Vznj/CMGTsuwsPTcVRhcpoGT5rFrh0xybTMdj80qm1Gem3kaFljSs
	PwrlJw==
X-Received: by 2002:a05:6a00:b46:b0:8e4:4784:d8ba with SMTP id d2e1a72fcca58-8f211712073mr5678867b3a.26.1797618167957;
        Fri, 18 Dec 2026 10:22:47 -0800 (PST)
Received: from [172.17.0.2] ([20.29.191.0])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef797055f3sm11425646b3a.16.2026.12.18.10.22.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 10:22:47 -0800 (PST)
Message-ID: <6b2579f7.7679313f.e1021.6667@mx.google.com>
Date: Fri, 18 Dec 2026 10:22:47 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============7700763080204265304=="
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
Subject: RE: Fix broadcast discovery after unicast playback
In-Reply-To: <20261218172502.2092634-2-luiz.dentz@gmail.com>
References: <20261218172502.2092634-2-luiz.dentz@gmail.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============7700763080204265304==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is an automated email and please do not reply to this email.

Dear Submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
While preparing the CI tests, the patches you submitted couldn't be applied to the current HEAD of the repository.

----- Output -----

error: patch failed: doc/functional-bap.rst:829
error: doc/functional-bap.rst: patch does not apply
hint: Use 'git am --show-current-patch=diff' to see the failed patch
hint: When you have resolved this problem, run "git am --continue".
hint: If you prefer to skip this patch, run "git am --skip" instead.
hint: To restore the original branch and stop patching, run "git am --abort".
hint: Disable this message with "git config set advice.mergeConflict false"

Please resolve the issue and submit the patches again.


---
Regards,
Linux Bluetooth


--===============7700763080204265304==--
