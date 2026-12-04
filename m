Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796422441;
	b=IUIMA8x76Y77jQxyutAKBaGvct9mCbtxEpWOFqhXqkU9EKW1SnS1NwbNTPS0BgOot7kv
	 lx5fuYjFDUipSmx0ED+DDviR/5xuiFh1kH/O4uzsTxe0DB1CrE5euweOvRKB3ZZFQnywh
	 yu85Wy2DQVJvysTHzxzlj+i5No5tBDep/gko+YcvWwRHvkCoVF/nsQd8CnsBmQeYORGhV
	 xPtAW+cuWa646XywLsGle4Lo+jcQHfgdepKsEB1Nvb5Qp+o1Ot06Qdbv+Ib5fKwH2CbLM
	 G35j4beWw5KsKq70fc1H0qlNrvcx2+rY4MfpUt3lTviOYtlf5D6pZPMGSm/8yhqhL2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796422441;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=pVUJQZRuNbEa6VqTzNxI93vOlB1pcQBYe42vDGHWHRA=;
	b=lVXzgcZZa22uCM5KIJbl9jbZ5TxLgYsCbRmpUfL7Wqs+kdfOWXV4p3qEvJzNmysihTRT
	 NVi4cC54vv368xcoBOLdL8D2bzjxi7i3zqbxrfIhsqP5+2kyZ6Y7L420jcXPbivRnvn8m
	 UfnHmQDxd9j+7mbkgRoXLiCylL6e9UHtTm1FnrrW5CJWJVFgn5Ejm1LQuMFG08mUjmCDO
	 ls4eWktWLONtdJbofloRnfrct/YMl0X9tp0F/V22sZH2s28ZMHPUbSvH2mY0ONSU6ysb0
	 NFgHHu8qgAyq9tCZg1CeuJ8mY82yQQEoNS9OG7zbhsrbcLQSalS0WrEyP0BS7x3uMZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BsWPt+rh;
	arc=none smtp.remote-ip=209.85.167.171
Received: from mail-oi1-f171.google.com (mail-oi1-f171.google.com [209.85.167.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CEA6606A322
	for <linux-bluetooth@vger.kernel.org>; Fri,  4 Dec 2026 22:14:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8CEA6606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BsWPt+rh
Received: by mail-oi1-f171.google.com with SMTP id 5614622812f47-5722bc8ddc5so567924b6e.2
        for <linux-bluetooth@vger.kernel.org>; Fri, 04 Dec 2026 14:14:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796422439; x=1797027239; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=pVUJQZRuNbEa6VqTzNxI93vOlB1pcQBYe42vDGHWHRA=;
        b=BsWPt+rh/LrQxv5zGaFmY1XV/dOihgo8Bw4ZdaSoLEu8bLqjv/PaICZSMWraeWM7zq
         8rtzNaladgowtc1Zps7WDfACK041Mve5IRrGbYd6d67vz++cHd+svoKtgoCbqlb2EROK
         BBU36Q4e6u9xOVq/THVGsSY+Z8Yaa6wd/31sg4EmEsTgfBY+ozO79LoT7YIhfUxkcinP
         SMeohzt4G20EgC8axkzKlEZlbsTiIouPLVtt1C5JW4KkkYnR8ZqOJtX3HqBNZkV6J+zM
         pc1iKJMXRcKY/19Rck5Oe9cmsnFOYu/DZo3W6nt9k1Mq8Wnpbyxbq6m9BWRRK+bosB87
         z9ww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796422439; x=1797027239;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=pVUJQZRuNbEa6VqTzNxI93vOlB1pcQBYe42vDGHWHRA=;
        b=zmMHE36r4syfMRqyCjY2S5t294T77opQEdrO5cJS4nxwEW98zISUq7TiJlZ7iOIdZj
         n6PB5o8kUJ23WErz/HpbYxA1VwLfqqCgKR+fZmDiUN42kE1OaGatO6Ekz8M4F3A+rXLz
         JGS7tup6otdfUoDDrq2d5Ef29k8YKCtVu1qic7M26dHZUDnHrY6H2h5I8mLNl3N0fbEx
         wzW11M4wASWdf8UdgNfyKiZGGsuBfyhdUibw2LT3fXeX+Vgzmg0wbvTyxQCJ97lhseVu
         E1qdSOQubeSU9Tfq63VUgmcnDalVHv7o9f6Tm25h0npWYhF4FuPUBgfGkHuKNA175TDJ
         wwZw==
X-Gm-Message-State: APuU4Z97jcNRtlfKKr4eqfCXTfird0fRC0YI2Km3Sn4yE4pgin5JAbII
	t978LBXzUds3FUcArSb1busB5hv2QjUamHqSKKzImzixu9nII8Du35fwPW3Ccw==
X-Gm-Gg: AZFdTZcoCLl94z0F7J/0qelcwDniujMX8z02BNc+N05a+Pg0Fs1LyPwQkuSN17heXHL
	Y0dqg666/rfnBhOH2YtLpTZtSaD/e5Vczb/6JAJyvPM8gIphE1va9dgc339ft5MGH5NI1vyoa50
	CHg9vPfuX3Zy2U0zZJOZNUkYCwy5VG12Fu2ZjS+TkeKZiyTvRbxxoh7r4ozVQVQBo/4dkSzdAa7
	HYXp9Pi5qUfunGRHNqsLlyY1fccIsC0V/uBwqY3sQkcG862xZeSMJNMklesKzsgRE+nQvRZdoSC
	2IPCeMK/HcVcVZC2yQqUOmSFF2I73zeXDnhM/8UPfksKpOoouFaxwj+diPelSJIFZfRH+g+6oML
	kVyUQctGzDSSzh6OashPgKlJXm7AwC+ZER8fijMvZ/om9qbgGFkbavBfAYNvLUnanu8VPohEtmI
	iV2PO7ym2HwyBbCpoSBTHXJzZMKd67xrtNhaRnzEidymJ62n0K4Xhc1bEwbhzoAcAI6fAyaX7aY
	SrAw1Dlb5iQqNn20Pqyfu3N6LhjqXMalUu951Dc9DuNEduMOT6UOk83LAIcPpFiXA==
X-Received: by 2002:a05:6808:6789:b0:4e4:627a:e0a5 with SMTP id 5614622812f47-57f2081e247mr3234399b6e.40.1796422439430;
        Fri, 04 Dec 2026 14:13:59 -0800 (PST)
Received: from [172.17.0.2] ([172.212.229.196])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57f1f758f48sm2457445b6e.17.2026.12.04.14.13.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 14:13:58 -0800 (PST)
Message-ID: <6b133b26.7e650fc9.11cb3b.540a@mx.google.com>
Date: Fri, 04 Dec 2026 14:13:58 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============1840598693828150749=="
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
To: linux-bluetooth@vger.kernel.org, praneethb2002@gmail.com
Subject: RE: [RFC] Bluetooth: btusb: Try the device lock when the CSR quirk re-enables autosuspend
In-Reply-To: <20261204185010.1687331-1-praneethb2002@gmail.com>
References: <20261204185010.1687331-1-praneethb2002@gmail.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============1840598693828150749==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1232337/

---Test result---

Test Summary:
CheckPatch                    PASS      0.51 seconds
VerifyFixes                   PASS      0.09 seconds
VerifySignedoff               PASS      0.10 seconds
GitLint                       FAIL      0.24 seconds
SubjectPrefix                 PASS      0.09 seconds
BuildKernel                   PASS      17.82 seconds
CheckAllWarning               PASS      20.36 seconds
CheckSparse                   PASS      22.34 seconds
BuildKernel32                 PASS      18.07 seconds
CheckKernelLLVM               PASS      18.23 seconds
TestRunnerSetup               PASS      407.04 seconds
IncrementalBuild              PASS      16.97 seconds

Details
##############################
Test: GitLint - FAIL
Desc: Run gitlint
Output:
[RFC] Bluetooth: btusb: Try the device lock when the CSR quirk re-enables autosuspend

1: T1 Title exceeds max length (85>80): "[RFC] Bluetooth: btusb: Try the device lock when the CSR quirk re-enables autosuspend"
38: B2 Line has trailing whitespace: "    "


https://github.com/bluez/bluetooth-next/pull/1289

---
Regards,
Linux Bluetooth


--===============1840598693828150749==--
