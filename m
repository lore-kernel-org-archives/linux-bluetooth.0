Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796404677;
	b=4GcxED3yLs9lnrKk+zeA+/w0RXjC4vpoEQSWiZg+dwpRnm9aASmI/7LTSSK2pYqNhSs8
	 dmop2sYcLg0jaWX2H/6ZHeT7B54cJD5Tr98rmun85s+BgH3UQq647IJVAiwq1urdeRK19
	 EVXsh8XDJI+Mugi+uo6eYd+YTmdxMmAOtCMY3o+axWsz6rK9Z40og4UBsme1nOVDiSxTq
	 6tZSKASkJ4g3wa8Ze7lVNl53ytm/Gg5LvH4chYDV0SvM1hVFaTBbm83gEFgjPvCVBHgsI
	 Irnq/C3qnSSWQ6gNfXre0s6KNNSBszfe5cscJ+iadPky/xu+9niSyoRpJUDpTQ7F9/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796404677;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=SokAmN7TZP6MAYslJSm51hF0eE3aEhO7ZH4UyHIfFHU=;
	b=SB8jB29aGCJ5Y1mRkM08auvI3195vhHa4nidhWvKgHQJMziJ+Hd+ZF0qTHLR4+8p+mhy
	 /eJYMLhVRT5aHtrOSyKEK0Wc4RS3TqcspEA6yTEo7XYi2mIydTCJmekva9Ib9ZtnqA/ex
	 f0cSdgz8QpDEL5SerLDpZ9lo/GyefWFSV22GSngrvo0wbwEDHCIcCIVqGHrfUT6mYHOVb
	 YSYz8onY23S3WI2nLayLLHt4sx4is5rxe5PrwRjqsgObIKq8pgQLzX17y3vcGcq+NNCzZ
	 7aCsYHm5MpOV6IgoY8Rkfmnqe3aXp9BkJWqb2vJkTolI2fVI2+o9Z2egT1yG2DOMVFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dyiJh8xQ;
	arc=none smtp.remote-ip=209.85.160.172
Received: from mail-qt1-f172.google.com (mail-qt1-f172.google.com [209.85.160.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FC5F606A322
	for <linux-bluetooth@vger.kernel.org>; Fri,  4 Dec 2026 17:17:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6FC5F606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dyiJh8xQ
Received: by mail-qt1-f172.google.com with SMTP id d75a77b69052e-55ade1de0b4so10322851cf.3
        for <linux-bluetooth@vger.kernel.org>; Fri, 04 Dec 2026 09:17:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796404676; x=1797009476; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=SokAmN7TZP6MAYslJSm51hF0eE3aEhO7ZH4UyHIfFHU=;
        b=dyiJh8xQW/9FNkmTheCJlvKMz7ODjrlksTscE9Jd47jyHhfH8xqI8tQNFK/+ZrYdUT
         P9G43BZ+WVcai1xkIuFxU0juOnWKL/uaPH+7BruhOeQ1PV/3M5ViKXTMJefFqP5SzKkn
         8AVywB1uwMyUhiDXyLpgijO6E7ZsXsWD17kkw5EXxqrTf4ng8DkPjtS3+/Oq+zwH/Ssc
         D1289JnNXjkBOQN0LhLA57FblVqMxYUElTtGhgMSwnunzj1tPl+M1f4/1E8OtxSUJIld
         XW2+1JpZKhzoXHYEA4UKQa3NedC0gE+zDrjkPinEJetXhb4mvIe7Uyk6iZcxQnR3PjvE
         /uLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796404676; x=1797009476;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=SokAmN7TZP6MAYslJSm51hF0eE3aEhO7ZH4UyHIfFHU=;
        b=2T8BGI0GyFWQ74CUoKJhjb2y94CL082BcAhi3H2T9ShjJp3jUsNdDolZ1CLXpbVqly
         hd7AuTow97NgTxH/a33TO1684fZtYzWjha2CPu0YhMq/BAJGX7FdAq2AvQBwI+j7Uin0
         VsVr7N5ZKyY+WzEeOzA+G3FhuuEDJPlkoTjZMnN5RzH63Ki77gBR0iJDqI4P0KH3Wu4I
         s6mY/PgqF2N6TfwacDt6BtiDhZpfgLpuZqnYaRphq6uAl7Hhl2uGyl2pYV9B/lcEbxxY
         ZKG+/qhmoFUq+gsx3A4ZRL2K7gKd99lkbbM/7Q8CDuX9AvrvyBsr9g5rA0TYbVlfaH8k
         T2YA==
X-Gm-Message-State: APuU4Z+4CrRpLHp4aBDFRna/wDBnJ08+Y2EKe7JZ7HQDMDLHByu44AXS
	BrJkbYRJ9rJ4yL0OwxoMDi9spl3NMY3Meh3sE4iZOKatVIBfpwkKuaALJS1mAg==
X-Gm-Gg: AZFdTZeC5arDws1Ah38aQAQX0bg5QlqZvm74M1f3I+q9BX/L1Nj4rVg1Pr5iGeEFQs9
	Lp0SJdrO7HsxSCCpfkAiLKvzm6ezghND1wz9jwxpRYGdRZQ3l7xvg0i3nDDgyVPDeZlpkK1lI7s
	qCTkGReDoqFOherOB4tzpN7pHyCIurSsc2idex2YTqME1uciIIuy7t9VHVOJp2cyL2WNyBUl/m3
	pXwo6RXX3oj2eZt2fOQEljAl750nSqYh0rV5mr/GVGz+4fERtHIAldKiWB4yZ1xFV/KRiVFQ1r5
	J7SrJsKDW6Gws1Uyw36KxiO2/Sr4NDTXw+fVWxyWOofk4yPqwC+ID109IE1rIPeyrFzE1u9v+t7
	v1/zQZh5rrqnuW5Fgn0kY8Hufy+oih/LHBMijP9uQMdplcgIfJ1+6JbDV3eA9eJnEVXXZ2iRDUC
	5O5nnl0Id2pvEHoB3tic6uqLFgMsa72D+/KTkNQ2JPgJKG5/r+Qj3+PBF+DEbpNXLaRQhDVHc40
	fmnWxy/3imoyjclBfj7eiLmmnKTXKsuYmUgpzs9wwjznOBnlW4ZKhXnjec3o6Vn
X-Received: by 2002:a05:622a:4896:b0:55d:be45:fc8b with SMTP id d75a77b69052e-55e385983f7mr45146281cf.8.1796404676169;
        Fri, 04 Dec 2026 09:17:56 -0800 (PST)
Received: from [172.17.0.2] ([74.235.149.146])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921e05618d2sm26482646d6.7.2026.12.04.09.17.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 09:17:55 -0800 (PST)
Message-ID: <6b12f5c3.cbce3cee.3a48ef.b871@mx.google.com>
Date: Fri, 04 Dec 2026 09:17:55 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============2981093831832110109=="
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
To: linux-bluetooth@vger.kernel.org, clintonlee.taylor@gmail.com
Subject: RE: [BlueZ] device: Don't rewrite unchanged cache on removal
In-Reply-To: <20261204094926.24428-1-clinton.lee.taylor@gmail.com>
References: <20261204094926.24428-1-clinton.lee.taylor@gmail.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============2981093831832110109==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1231819/

---Test result---

Test Summary:
CheckPatch                    FAIL      0.52 seconds
GitLint                       PASS      0.34 seconds
BuildEll                      PASS      20.80 seconds
BluezMake                     PASS      321.75 seconds
CheckSmatch                   PASS      329.90 seconds
bluezmakeextell               PASS      103.66 seconds
TestFunctional                PASS      1267.44 seconds
IncrementalBuild              PASS      324.58 seconds
ScanBuild                     PASS      1247.62 seconds

Details
##############################
Test: CheckPatch - FAIL
Desc: Run checkpatch.pl script
Output:
[BlueZ] device: Don't rewrite unchanged cache on removal
WARNING:COMMIT_LOG_LONG_LINE: Prefer a maximum 75 chars per line (possible unwrapped commit description?)
#134: 
  fsync(28</var/lib/bluetooth/<adapter>/cache/<peer>.WFDQZ3>) = 0 <0.677583>

/home/runner/work/bluez/bluez/src/patch/15054011.patch total: 0 errors, 1 warnings, 37 lines checked

NOTE: For some of the reported defects, checkpatch may be able to
      mechanically convert to the typical style using --fix or --fix-inplace.

/home/runner/work/bluez/bluez/src/patch/15054011.patch has style problems, please review.

NOTE: Ignored message types: COMMIT_MESSAGE COMPLEX_MACRO CONST_STRUCT FILE_PATH_CHANGES MISSING_SIGN_OFF PREFER_PACKED SPDX_LICENSE_TAG SPLIT_STRING SSCANF_TO_KSTRTO

NOTE: If any of the errors are false positives, please report
      them to the maintainer, see CHECKPATCH in MAINTAINERS.




https://github.com/bluez/bluez/pull/2980

---
Regards,
Linux Bluetooth


--===============2981093831832110109==--
