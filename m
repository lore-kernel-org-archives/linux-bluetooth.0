Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435082;
	b=oJqQ73ZNPkFB2lwp4LW+Yi4ZHEHnJzHkFBhg8q97QlHEDB7wzRfVndSgwD6YO+ruParW
	 8TQqqR3LvE6ZN+SzTP3XagzMofxFKOEJncYOi2A+7g+hmgAyjrk5nXuVfb63JgnPJXJB3
	 5BowQ4S6nDLJ29aV43ZCZB4WhjnisW0/YGNowTxGph7OSTSt2EmKq1wtvaaWDUrN8PMLL
	 pidx+tCdHmGQxYM6nDN3IvUNhTQRINDFzundOkG56oSvxAAXhn3FuDP3KvdWcnl6C7WCS
	 XLD026lNHptYWcrBnRVF/Sv2R3yVndBxgL/q1ncELLgJPKAw6IHo0kYNseSAq5NdtAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435082;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=iz1bKApUj7JPkrXvD+G/5C6KdD0gAtzC9VmYGomUoHU=;
	b=D9tVtqc1ykFY0uszHvtlACEOjPQKwpFK7qj53JLuKevxrGyuELO9NmPnar166ZlWR8Wb
	 S3AQnx6dthHTgsLnJa6THmNLDBUvhAaZyqm/JrYHwDIsOxMMsVFrmh6Fh6/FZRXjm0UI0
	 T33k7rhA3PxsHhnldRnytgU8M/u3Rs0OjPQvUA+vA7nsS/dc1+1j4vqEvj8TfAQADPekN
	 K79+SVuOanXyk6HUPrka5LnteCQDVKtQa4MZmaRor0YVfoTIglfkzgz7aRZEVwA4Zid86
	 pnF6OXDRpiiSuM+ssXEYNpmr3JPsf/qd62czYqrHzDncGgVS5zqlLxQ9b7N5Abz+qQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AatzUzho;
	arc=none smtp.remote-ip=209.85.167.176
Received: from mail-oi1-f176.google.com (mail-oi1-f176.google.com [209.85.167.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEAAB606A320
	for <linux-bluetooth@vger.kernel.org>; Wed, 16 Dec 2026 15:31:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AEAAB606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AatzUzho
Received: by mail-oi1-f176.google.com with SMTP id 5614622812f47-4b190cdc9feso1378226b6e.0
        for <linux-bluetooth@vger.kernel.org>; Wed, 16 Dec 2026 07:31:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797435080; x=1798039880; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=iz1bKApUj7JPkrXvD+G/5C6KdD0gAtzC9VmYGomUoHU=;
        b=AatzUzhonKyV6Dp3GRD0pPOxPM5f7X5MxXFb0lf7o9DPImB3bcMGjlieLyJsqNAbdj
         ubNjbv6IzGL+JyUhJVvSFeKuzn2EQdd92lyilvS1TFeISRrShMs6PZkkwv6rs2uAhhAb
         +LhmsiUhjMZs2DCYxHno0TUpPIu1/SGdJwtITTdWecG57Uy22CP4JNSqk42XfeuUuh0W
         /jAjsUkV/eRYFeD8O1tgv4OPYmC2rY56NY016N/H4pnsBkprl6QbvS++kiAYa2QczXLq
         z9la53RKOoH511VTS4x52bWVqEwZIH4MY4g6FNkLfcho8G897TbLSJxZbgAw6kCmUag1
         eeVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797435080; x=1798039880;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=iz1bKApUj7JPkrXvD+G/5C6KdD0gAtzC9VmYGomUoHU=;
        b=E5Qhbf4GWxPpRciANxeMAje9J5pVaOIHEYvNQrRtkGpkIt7Ojn7ZqSIRIIP4a6wUvo
         6xExAubcFahjp/j6pRagxeBkgZvQrYYKLkCWO+h++uE0IJMdiHegwLAqVrsO0AeC8WdY
         XKH0jimyFHeRKiAB0krcgFq7fbfsWe4DgrhFuweJjMv5/Pr8hianMTUyhBkYk7t1FpNF
         +ZIUYSvpQEoMg0/MXL0w/+WsCDpvqQWR8eShpqg9FFPri0KjHRkrrlAKqrvcqb8e1XbK
         4WHV7f33wNI4hJn9AzPW98TkETNng54CN9+8OIPrSW1GM/bl1usN5xpqsXx9B/nB5cGf
         OAuA==
X-Gm-Message-State: AB4q+uHMSapvhe1hn2m+BLnw/JxHeS4HsFwz4HPKPCiLbvUNS9nMSRH6
	j7nHHBEoY5U3xMtJ1WcXOqmzVlXR3fTIOnRP6bfyekkx0B6e6QhsRA7vMPbAog==
X-Gm-Gg: AZFdTZfGUt3bwTRi7TiH5Ep801GXEA26M6NlFADiwIkPIbyMkUGIpdvMRhKIPge2y9W
	Qls1gTjUz0a4rFUjLMNCpqVLWj/GmVo/6tTXYnzf+byPPaEJGk7MtodnLE0SmbZt5dvLrx6UB1B
	W/ovqBevz7D0Ii6WdhrlCQR8kDOHS3lkVDchP5GUkRgToPyQHKShamnLgmRSEsfWYNMo+gb9dCV
	vObWCAPf0uJnp3jsHBVzzXBMBbgkcIWV/nNaHVvsTqXqQ6G7auS7FP1XyFEwjNOKrPUWunmjIlq
	ynon4A99DcyG0eAuq59nOEB1opKK9Uj+6ZH4DcIFNiXLCBSLtgUIXdfQ9E6Cm7PMJTOlkl7wmz4
	4T2cSVl9PStwXmz+aa6mYzZoBijHPBUFaf1xYy9ZVFkIYdgN6gl8yXgGLs+Ss3v2gFiQCks2443
	RunxGvXhJEfz2lgjXwxsuIlliyz5V0+qa5bxwsr4nvBHMBVm3yAjEFVnQBOhVAHOsKXVqjvDnm3
	OixoYZ12s0rpGNm80Uk1JLSN8bW5bs4dJxdO+g7R89TPIxf3oqxWBJJZEB44nsSk5BgqjhkNMbk
	nKAs33gMoQ==
X-Received: by 2002:a05:6808:4f4f:b0:57e:ddb4:328f with SMTP id 5614622812f47-581dd4b7e00mr3463599b6e.7.1797435080402;
        Wed, 16 Dec 2026 07:31:20 -0800 (PST)
Received: from [172.17.0.2] ([172.149.41.171])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-58043d4b1b6sm4140307b6e.8.2026.12.16.07.31.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 07:31:20 -0800 (PST)
Message-ID: <6b22aec8.5f2b1e0d.173195.5c22@mx.google.com>
Date: Wed, 16 Dec 2026 07:31:20 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============8823065226463243152=="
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
To: linux-bluetooth@vger.kernel.org, cod2643377464@163.com
Subject: RE: Bluetooth: hci_sync: Hold hdev->lock when checking adv_instances
In-Reply-To: <20261216043640.877-1-cod2643377464@163.com>
References: <20261216043640.877-1-cod2643377464@163.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============8823065226463243152==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1244932/

---Test result---

Test Summary:
CheckPatch                    FAIL      0.56 seconds
VerifyFixes                   PASS      0.10 seconds
VerifySignedoff               PASS      0.10 seconds
GitLint                       PASS      0.25 seconds
SubjectPrefix                 PASS      0.10 seconds
BuildKernel                   PASS      17.56 seconds
CheckAllWarning               PASS      20.20 seconds
CheckSparse                   PASS      22.50 seconds
BuildKernel32                 PASS      17.93 seconds
CheckKernelLLVM               PASS      18.14 seconds
TestRunnerSetup               PASS      408.55 seconds
TestRunner_l2cap-tester       PASS      14.96 seconds
TestRunner_iso-tester         PASS      10.19 seconds
TestRunner_bnep-tester        PASS      2.78 seconds
TestRunner_mgmt-tester        PASS      81.98 seconds
TestRunner_rfcomm-tester      PASS      4.00 seconds
TestRunner_sco-tester         PASS      4.90 seconds
TestRunner_ioctl-tester       PASS      4.01 seconds
TestRunner_mesh-tester        PASS      3.97 seconds
TestRunner_smp-tester         PASS      3.89 seconds
TestRunner_userchan-tester    PASS      2.81 seconds
TestRunner_6lowpan-tester     PASS      3.94 seconds
IncrementalBuild              PASS      17.17 seconds

Details
##############################
Test: CheckPatch - FAIL
Desc: Run checkpatch.pl script
Output:
Bluetooth: hci_sync: Hold hdev->lock when checking adv_instances
WARNING: Reported-by: should be immediately followed by Closes: or Link: with a URL to the report
#121: 
Reported-by: Jing Chen <chenjing@whu.edu.cn>
Reported-by: Cong Wu <cnacwu@whu.edu.cn>

WARNING: Reported-by: should be immediately followed by Closes: or Link: with a URL to the report
#122: 
Reported-by: Cong Wu <cnacwu@whu.edu.cn>
Reported-by: Ruichao Liang <ruichao.liang@ntu.edu.sg>

WARNING: Reported-by: should be immediately followed by Closes: or Link: with a URL to the report
#123: 
Reported-by: Ruichao Liang <ruichao.liang@ntu.edu.sg>
Signed-off-by: Yi Lu <amatri@whu.edu.cn>

total: 0 errors, 3 warnings, 0 checks, 99 lines checked

NOTE: For some of the reported defects, checkpatch may be able to
      mechanically convert to the typical style using --fix or --fix-inplace.

/home/runner/work/bluetooth-next/bluetooth-next/src/patch/15095594.patch has style problems, please review.

NOTE: Ignored message types: UNKNOWN_COMMIT_ID

NOTE: If any of the errors are false positives, please report
      them to the maintainer, see CHECKPATCH in MAINTAINERS.




https://github.com/bluez/bluetooth-next/pull/1387

---
Regards,
Linux Bluetooth


--===============8823065226463243152==--
