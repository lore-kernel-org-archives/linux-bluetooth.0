Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798185430;
	b=Ez6xHT8QCYL1avoBlNjFX0tuVsZ7sp6SfYFsZkiVPHrYVKEGzHy5lpM6R9UYYgkIwYWQ
	 PlIKNZ630krDHNAKV/FPdb4Y+VPefVIMsEH7mpEGmUHDpOKZULl1ZLEk4m0K3vFoHaHIs
	 7Vvi7mwnALtKjZtWWqKA92WS+DNhWSgiC0HVB1qd8J9dIu7/fWPad0DCAckxA6dnt7a5z
	 sK1EK3GeOyWmtBRAy7KOnOMMdqDz+ZxaKTrbDsCN69ZxFS448VwLb+GTNw588w75QbujE
	 mRRXti7VvJbDQf7I61DJL8dE5BZNxFFtKURER3lfU0D+2ZK7WTeINtjVG+8UQfyFrSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798185430;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=olAEMwGZHFA1V2to117Kt0Mk3UpYrYpsvBzuvshzG4w=;
	b=jOP4GBwLP5BtCYArTeBXL1C+Fv1RFKU8/+OJQB6X/Ak/zQi3OOdWAMWR0hn5hODbTC1O
	 DnvLOhqLsXs5z/isJ5EO63ENatGIUJjao/lnJRRV/kTt3tM8/yPavrmAIoOSwM0Huu62H
	 LKvytHP2v/zR2au27tL5qNdl85auWIPyTuqw1uGocpS/ktp/LDKGb6nm0WMYQMktQpKWn
	 QXk9BwoHBOCAGzY3XNse/GIrzwV6pvFFpLmMQcw6bpBduVBd/AjNvgMMVM4ksY9grtaJ+
	 bmswCHNNz9vWiNy9kBh6mi+WK+tu6GYcKpxMksHd+vttA0Ky6eMlt0kbTwwfuxy7ylQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KQIpW1S3;
	arc=none smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFE97606A31A
	for <linux-bluetooth@vger.kernel.org>; Fri, 25 Dec 2026 07:57:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DFE97606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KQIpW1S3
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f71d900664so30581985ad.0
        for <linux-bluetooth@vger.kernel.org>; Thu, 24 Dec 2026 23:57:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798185429; x=1798790229; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=olAEMwGZHFA1V2to117Kt0Mk3UpYrYpsvBzuvshzG4w=;
        b=KQIpW1S3dpmN0l7tVbkMSQ14RQmF9l+4inM/8c9UeBXf8LINnWr5WwITgKaNnVX7XH
         XvhahbYXhg2Bsqf4imyEeeZmyi+u5XeNQ644eYWx0rV/BUQRZhRB1elLKluODzXLRTWQ
         lAeWV1/gTFTwjzga5eVJGL6vgOsMMHQ+uR5xjYYpFOeWcRc5pHrAPbLhMCCHGVJ5fk/n
         6vscn9q0RmA5CyPgFdc9nE3VU54eerSwZKnYRDZyCukRCMcKwCQZoc7IIjbUX52MFjUt
         88AH5fZd87PiZ7HPQGWxGd4xKE2liJQpWyF8lJQrBW4mKuaTmatATtNvKLZUZ5/s7eqY
         ALDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798185429; x=1798790229;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=olAEMwGZHFA1V2to117Kt0Mk3UpYrYpsvBzuvshzG4w=;
        b=BElH3/vYZ9GoyMCuqqzY27I7sVdfFK9KTw8kLfprA7jAKphT0Qj8NkmV6U6iGQbCDA
         j5roXSxFnUFTC/fFZXdeFDgFBhGCtYMNQFlha3fZvCbObG+KMQOlhmgBZ7CRAdO39Woj
         CEbKBxpJHcrBZHijJhPFs80BR0lou9/4KJKl+d3rksc33FPPD1wuVjrResrf5RLPBdg3
         y6Xh9+bYGtSQlsAQUkxYBRGiy4bVHtwgL08PXdwIGVz0ERGYEn72PbFRC2iHydOHMmEw
         3kVIBDnjj6TJfEzvnGMQbQDTBZe9qz21ACH0hFE6EPt1Dq/YKNhwti1rs84eoBwS0+xa
         wXjQ==
X-Gm-Message-State: AB4q+uH7P7j8Uo7+ahqPhgbcvixp62pBp4WO+0QVna84HqCXJcU/S6xt
	lbteK3op+KjwMGnuhpNX5DGMYI/ISGbGtQLddVKWHeKeT/IgO300ULD8BP5F1A==
X-Gm-Gg: AZFdTZd3mjV6Rl7NOk2RBfnggOxsg/sH1ERF9TlRtINxiSMam3e4LXIDNJ7HRf+rTVL
	SoXo+4Ws9dwhTllPqo93roy28iCpihtDpQXsMKsha/XemIkbmgGSvCtobGMMnqq++hSYv+95ujW
	zOtnYvJ9MOtH2bPRThCrWpn7fdmRh4aY2K5oDShmk6OxOZGUfr3M9aDTAtDtnLz/A6EaF0+IFhh
	Mktus2Eiw0fwjT4ASCRD0E4olp9Xz3v+1N5eIBcRdESt39wnzsLKANt4p/kiRnJxO149mGYJYaw
	GFsx0llAE1NUuHnvqSytD1jnwkTQyWh8FB51OZK1afp6K0d+E3ivGxt4h+k49c/RsIhumbvZV8b
	gE4BRo71maVJ5YmRYcxAPKmHBolx8BSdWkOhhqpSIbFRRZFgvl5beYdqhRB6KUEPPJkUfDqLoGg
	mikTuCR3pNg8g25PlXiJBO9cYcTrKi1X7j8mWKJgMyEQF/tP91U10VaRNGPWdeoDNVi5uIKsYUh
	WxKvm3EDSKeu6yETQpA0Ypl98rIafeHDYD4H/gUQx8TUXq8fssCetCzqR9xXfRbz1eu+ALTl9UT
	+PO40l0=
X-Received: by 2002:a17:902:e54d:b0:2f5:5da4:1160 with SMTP id d9443c01a7336-2f77236153fmr115943655ad.45.1798185429218;
        Thu, 24 Dec 2026 23:57:09 -0800 (PST)
Received: from [172.17.0.2] ([4.246.62.230])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f727ade693sm107938225ad.12.2026.12.24.23.57.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 23:57:08 -0800 (PST)
Message-ID: <6b2e21d4.1bdc9ea5.1ba130.5a29@mx.google.com>
Date: Thu, 24 Dec 2026 23:57:08 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============8447159109444408719=="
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
To: linux-bluetooth@vger.kernel.org, junlin.zhang@oss.qualcomm.com
Subject: RE: Add QCA6595 Bluetooth support
In-Reply-To: <20261225-qca6595-bt-support-v5-1-e46f548b0d61@oss.qualcomm.com>
References: <20261225-qca6595-bt-support-v5-1-e46f548b0d61@oss.qualcomm.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============8447159109444408719==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1253472/

---Test result---

Test Summary:
CheckPatch                    FAIL      1.84 seconds
VerifyFixes                   PASS      0.08 seconds
VerifySignedoff               PASS      0.08 seconds
GitLint                       PASS      0.43 seconds
SubjectPrefix                 PASS      0.13 seconds
BuildKernel                   PASS      30.73 seconds
CheckAllWarning               PASS      34.64 seconds
CheckSparse                   PASS      37.66 seconds
BuildKernel32                 PASS      30.46 seconds
CheckKernelLLVM               PASS      34.01 seconds
TestRunnerSetup               PASS      747.00 seconds
IncrementalBuild              PASS      30.26 seconds

Details
##############################
Test: CheckPatch - FAIL
Desc: Run checkpatch.pl script
Output:
[v5,1/2] Bluetooth: dt-bindings: add qcom,qca6595-bt
WARNING: added, moved or deleted file(s), does MAINTAINERS need updating?
#205: 
new file mode 100644

total: 0 errors, 1 warnings, 80 lines checked

NOTE: For some of the reported defects, checkpatch may be able to
      mechanically convert to the typical style using --fix or --fix-inplace.

/home/runner/work/bluetooth-next/bluetooth-next/src/patch/15125383.patch has style problems, please review.

NOTE: Ignored message types: UNKNOWN_COMMIT_ID

NOTE: If any of the errors are false positives, please report
      them to the maintainer, see CHECKPATCH in MAINTAINERS.




https://github.com/bluez/bluetooth-next/pull/1445

---
Regards,
Linux Bluetooth


--===============8447159109444408719==--
