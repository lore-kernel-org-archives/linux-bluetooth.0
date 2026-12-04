Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796405151;
	b=GcKOBa62uYkw15Vd5kIxQuukf4gG9etgC7OIPkG7BqDJ5ykaFvLHWq79epzi8E5BBUsa
	 BZomigZhEGcgup6XtZyZP+6TFvVhIsK+CNWBjAFYO/8lTh7mG9mEU5rJLghin6WRjhNfI
	 d4PV5yZUdk5hw23W1AJ9TfbqHDfAjGs34gYYdFz+kk1epRuDnXptPuzP+wK8SIAnLAzaY
	 vI1/yIAhsPJE6vxg6IT4vPwbtEMOn81TzUh6JM8efs16pxyXWiv0Ck4ptXHnBt8rbxAxH
	 066F+HKK0/HaN3ArbkWQKB/UTRGcNHqvOBRa5dTiAaJWfPYVLeuc5KUvl6cTfRQurVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796405151;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=3O1rKokExFGiK5+WjoKcTmOt2mBLdbhUjg7rCR62zl4=;
	b=Ev6H4b+lTELaus59KbWn7lt0rt2MLTiA7VtrfUziIWJY6GpZY+T9C3n3sesH9eUt5K8J
	 EKjmx4PHPEQ4CWZv9REOiNcpDTFrTWN8jLHeD1vWtIZQlKIIcjMDG6984XfEYGsXCDJlW
	 dmD3UiuqTkEkAAKjHlejRCRcu/DbCyH8OKPKhB2eAjqCYdbcdmLvpi/x2JvZJ/BF1evgN
	 Hlc3B6SNan+fHhlvsfAWZlEUgIbSrLNPymKa/Os6Nth3tnTwgk3lMtIMwQVnn50JfiSat
	 Zd8/RM5vqpLFItH8w8Vk93kNptuWTeBUT7Hn8JeSP4qpMK3+So4uRJ4Dm5fivY9m2hg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=udflOgTs;
	arc=none smtp.remote-ip=209.85.222.169
Received: from mail-qk1-f169.google.com (mail-qk1-f169.google.com [209.85.222.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E496606A686
	for <linux-bluetooth@vger.kernel.org>; Fri,  4 Dec 2026 17:25:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E496606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=udflOgTs
Received: by mail-qk1-f169.google.com with SMTP id af79cd13be357-949dcf80821so100141185a.0
        for <linux-bluetooth@vger.kernel.org>; Fri, 04 Dec 2026 09:25:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796405147; x=1797009947; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=3O1rKokExFGiK5+WjoKcTmOt2mBLdbhUjg7rCR62zl4=;
        b=udflOgTso04XX6hhmHQ2mnBq7pOFWZDL6uR8F8kewDedXxXaO/ZnpMv7xtlfNOMjHu
         Ncgl9pedySGq3gFIiB/BF8bj6FwfivPrO4bHZtrvcoteUgk5Tb9a2ijD8NVb6vSls8Qz
         HirR61Q00nTSss1THm3j4m3AtAzXPQFBanqjygifv/sjsVOf0z556tCR9znFJKmc3xT9
         5w94IvaZdayMxtSse1heH+/oo/AtF3ImNQXiLStveBokEEniBEbByls+PLnsfZTbLyri
         WckcYpDBnFUiWdS8xB96SvEMpts96qVnMKLNdObRJ9VTmELv3GKPzbryT3BVubdSEr/5
         C5+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796405147; x=1797009947;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=3O1rKokExFGiK5+WjoKcTmOt2mBLdbhUjg7rCR62zl4=;
        b=TsAc/nvtwG51QQHnX+uI7ZzIBcq1fY449W2wJnKIXCUFafxyILQY5MKxqrOSUTy3oL
         AEeTuHc36jJ17WS4D0aiYB5rdrar7VVXTIrVSvv5Szpow05OqhkdqVvheAFKjq0+dPEc
         dpbnMwd3XnXKzYICqDebiKzC3G5TZlaEAcapyzDLkYMJQOwcw1LNtqEtTbINLxvLbfzV
         G5Zu+ktspsNCc4PkPE+pTFxVtXTYRgpNjBK/ULnG32gBfL+3kpzp7/m6MFw3krPpn/0a
         97iuhuO47lS+HLLRZmdofYMDn416zSXl8YkHanPtF8k6ggnZnFRf20zAe5Gd23XniBBB
         vW6A==
X-Gm-Message-State: APuU4Z9bncGn0890EHHYgf3NpfaBjW1XyxOflk6YsQBuTmaszPRk1vnH
	g5Mm8R7nfucVrGRJA+igJzONTjUaOEzj0r+Njlzvqk1F4uZ0cJBpog3Yt4POJA==
X-Gm-Gg: AZFdTZeX6xQXwL4uPy6A0OegxUJWSksyamUtKCHh4UilLeAD6Sk7fjPHuaDzyqUJZr9
	JSTr0waBOLmqizao7BbTKqk/4fRTWc5SmY3awggtWak7ZzOChdvur0fEQR6xmjn/JZS8YAzaXjY
	ig6C+XNCBid9ghtxKRqPgDKDXsmq6AsGU1gSkxIdIlOVelnj/K0ixymCw27V2cSNOl8/RdrIYQx
	Wg+91UA09qRUoCnQvTQsx7dDrBtcDCPQa2LKpJ3MuQmN3rIWc9bCwu8LCV/jUFbZUX3JAyG1h8M
	qmnBWv74Jy1JgXhu+Kp7ysQ54pDGVWvoPsA/meW0KUta9D2e+c1FusVBBlviKE3ChZeUNgT0yAu
	tkvVLRtkTFJCL1WlRCYDVZM25yFIY7q+HpCve49MUBdNgjytsnF9eb6BnXB+scU9lvk3h3ohV8y
	mBcqFE3hblyg38nHnzF2UOAzRmRAQb9kCsJ7FEScI3lqSnoSmvui8EBt02Q9Vndq3D7H0JH5IrA
	weMgqMrU59Y2lop3+XVV7g0MN0AKKwYB3PGITxUca96fwlUqijFq1uUcR7Vy/sC
X-Received: by 2002:a05:620a:710d:b0:949:698f:8bea with SMTP id af79cd13be357-94a82de8f5emr423010785a.34.1796405147108;
        Fri, 04 Dec 2026 09:25:47 -0800 (PST)
Received: from [172.17.0.2] ([172.206.246.68])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f4f627esm278923985a.33.2026.12.04.09.25.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 09:25:46 -0800 (PST)
Message-ID: <6b12f79a.dbed2252.343957.ac14@mx.google.com>
Date: Fri, 04 Dec 2026 09:25:46 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============5784526726230593055=="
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
Subject: RE: [BlueZ,v1] doc/ci.config: Enable CONFIG_BT_INTEL_PCIE
In-Reply-To: <20261204153550.1203932-1-luiz.dentz@gmail.com>
References: <20261204153550.1203932-1-luiz.dentz@gmail.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============5784526726230593055==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1232192/

---Test result---

Test Summary:
CheckPatch                    FAIL      0.42 seconds
GitLint                       PASS      0.33 seconds
BuildEll                      PASS      20.49 seconds
BluezMake                     PASS      321.47 seconds
MakeCheck                     PASS      14.54 seconds
MakeDistcheck                 PASS      151.24 seconds
CheckValgrind                 PASS      364.50 seconds
CheckSmatch                   PASS      321.15 seconds
bluezmakeextell               PASS      102.53 seconds
TestFunctional                PASS      1250.35 seconds
IncrementalBuild              PASS      313.54 seconds
ScanBuild                     PASS      1216.30 seconds

Details
##############################
Test: CheckPatch - FAIL
Desc: Run checkpatch.pl script
Output:
[BlueZ,v1] doc/ci.config: Enable CONFIG_BT_INTEL_PCIE
WARNING:COMMIT_LOG_LONG_LINE: Prefer a maximum 75 chars per line (possible unwrapped commit description?)
#117: 
CheckKernelLLVM with context analysis, cover drivers/bluetooth/btintel_pcie.c.

/home/runner/work/bluez/bluez/src/patch/15055378.patch total: 0 errors, 1 warnings, 8 lines checked

NOTE: For some of the reported defects, checkpatch may be able to
      mechanically convert to the typical style using --fix or --fix-inplace.

/home/runner/work/bluez/bluez/src/patch/15055378.patch has style problems, please review.

NOTE: Ignored message types: COMMIT_MESSAGE COMPLEX_MACRO CONST_STRUCT FILE_PATH_CHANGES MISSING_SIGN_OFF PREFER_PACKED SPDX_LICENSE_TAG SPLIT_STRING SSCANF_TO_KSTRTO

NOTE: If any of the errors are false positives, please report
      them to the maintainer, see CHECKPATCH in MAINTAINERS.




https://github.com/bluez/bluez/pull/2981

---
Regards,
Linux Bluetooth


--===============5784526726230593055==--
