Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797638859;
	b=GBNTofDt1D/dHc8Ka3tkt+T8+twq1Wi2gMyo+obO9odAm80PY3doquFM3ihGOCvjpWN6
	 Jz26UzEAh6VeqVuzBCNwUq3x4LSjicAG8gGcwjS4LlGO5qZR7dA8Wor/Yf1dZzqC4ZhLB
	 Ek+FqqyAfZ1E5OATWyEr+5BjRfl51Igk8eSqoTqoi4gPXfA0O9alJKUSaPLR6SDfY260u
	 mK7ewh0GIWxTftTMEM2d0NVPSWcALQecKIO85jUuvkABU2M7GrLuLFSD1xI/KSB9+OW2O
	 gqOV7xuIPEgosFYvqVhfv6Lxlw0fUmnDzWHPK19JkV/ToN61uBvZzSTKohW/M0PPfWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797638859;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=BCr1cR7aDjSo4z1I8WQ5d5dY499wfP+PdaMM/Nwg4Ok=;
	b=h00v/6dhGkU+cqy7hCk0xzSF3eNhg/y5609QiYv46Me+2wvaI8S05x8bu9F8+JEVZVps
	 igf+o4l6TzgsRWuW32qFxUoggNl531AvlR+i7V0ENLsfncX4PF+YfEowEKJF40FgDVI62
	 kuBCCMXgP0Iv/iBoaSMBlCb9m29+G/m7CsmWqvGoEHm9SoIwMe2qWYoCnxHEz9+x/SFY/
	 BdI4jlpiv5/hPYtTgofqkjhN5HGmOlqBcXvD5GZvVANWgkkR4ndUwmU2q6YCFRkJCLg4j
	 vUngGps//4HMN6A9UHrnqMlyNpvDo9xexOLY7DMIwk58fpA046VbbCELOnPzu6yMakA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xXfg9JSs;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23E2E606A32D
	for <linux-bluetooth@vger.kernel.org>; Sat, 19 Dec 2026 00:07:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23E2E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xXfg9JSs
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38a18d15c4cso3931689eec.1
        for <linux-bluetooth@vger.kernel.org>; Fri, 18 Dec 2026 16:07:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797638858; x=1798243658; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=BCr1cR7aDjSo4z1I8WQ5d5dY499wfP+PdaMM/Nwg4Ok=;
        b=xXfg9JSsycPfnR2DkIFmnBaDVD79nT+ZaIWtSQLrv8omFXTZpUwmQugSIPwPB8o9mj
         XGRiVfJAZ2DlAZsth3LaFfNp9Js5qtMavarSQNHQ4BXib/PkMbM9L7W6nBQQ7AjN9XzA
         GtLJrjWLx2lVZpct+2LVBYgsaL1J9QdZvnsyBSR9ZQ1ZK67aEZf/f936ZHUU/3GK2jQJ
         ub/Hauj7pv2ymGBDmRsVYsB0vERL/lXkwr1kUNo+PHRQUZSUq1Qj8sgK/bsVj7rGrpmZ
         gRIzVr604pP2rImq1zwy96XLz5c/v+i9IgpYPN1vQ4FjQ4kFFUXLYY4eImeo4c/0fcW6
         Kv7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797638858; x=1798243658;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=BCr1cR7aDjSo4z1I8WQ5d5dY499wfP+PdaMM/Nwg4Ok=;
        b=VIqVJ6WSP6C6iVlXlG4tCfyyP0UH9MSvfsqKxMtogWroN+yfWfRFuyAJfXFcTYeQSC
         bdwlj3ELXNtrYrFdBl07G3kgkSuPgZmJP6tyVUnFNUGjJKd1Kbsugkk9zphDqlD2LVs5
         PbPtduIk1mq6/smzpgVmEWZQ358M5lf1VqT1ATEqjxT9uRkZjVEVCaZonLR22vjJnd1V
         S8OPPREfOAqfuoaRWZoMCdU0qmO9Oi/9Ik76iCCP1gHRwyuzUxFxiMHqv+4k5G/YQrxD
         Y67Uz9ynWO+cUWg2+E5xS2YnTdWA0+ZHYsC5yOIWLtiW0qI8AZs9bGlusNr1hYcAila5
         oQRg==
X-Gm-Message-State: AB4q+uE0HRm+tBEdMkEo3awJixjDDJdsKB09hbMx4giRZ5KaQGWY2gkQ
	/KKmq4fv4WgXJovW3wQSUj7d8iL+HIps+wXx/qJCADm+O4LP6QPTulskoPg5Eg==
X-Gm-Gg: AZFdTZdttKd6wEkYV1JIsuYm+MKIdYNWt1LPekSpEKm7z6wDAxCwXFqsetUEERDJ0lV
	CJCS7szu8Cqzt9qh/Sc6CyVtuprhH/OCBBVzEXZtudrShaXzV9WDFNijAXb8CejWfyWBW0N7G9R
	evL8fXubFK49XDNwYA7pW96sabm+5DkDQYvbV/FBcrf3ahtFarOvysDeuYfw06DnL1TlhgpzKhz
	Nd47CpOLWjk00oN3mEZ2zYVNBgEA2i9NInyVPy4Q6/tyCqGjjRUhCwHn2nkk8j5r8CKBSJ2Lz4b
	qSY/ay1nA3OUbjR4dX3afP3I6IshKO9bVW9M9nST3eEYIVo0JetQLwM5rQgmtEltW+BuI/9oPBf
	7XXQXFk+RK+4aAxCxd4mmjOl4RhYouTEE/DyJt2soIwlUuXrPU6EqZqp6QOfFoRgB/izTZ/05Uv
	tMuVIzUd4iVavMNxVh6bRmOsmMsHMIycwpFIV8ETa5t4JseqlSV5QaXxdXbWdCeoNrmKZpARtat
	xTpgnnZpymnGb/11D6kLcegD//wc2D4GPzODc4elykBrsHq9iHqaGXlZYgEmFW+PsJGsNHZoiXO
	oax9Sa5P
X-Received: by 2002:a05:7300:72c3:b0:389:cbf4:eb31 with SMTP id 5a478bee46e88-38a9a38e51fmr216522eec.8.1797638857996;
        Fri, 18 Dec 2026 16:07:37 -0800 (PST)
Received: from [172.17.0.2] ([104.209.11.18])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb472absm667587c88.8.2026.12.18.16.07.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 16:07:37 -0800 (PST)
Message-ID: <6b25cac9.45417901.1c1c89.3a5a@mx.google.com>
Date: Fri, 18 Dec 2026 16:07:37 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============1784003784050869161=="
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
To: linux-bluetooth@vger.kernel.org, xuyuqiabc@gmail.com
Subject: RE: 6lowpan: validate the headers used by IPHC compression
In-Reply-To: <6be19a38bd72edf8a90f1d58b53ae9dc0ace8c1a.1797568681.git.xuyuqiabc@gmail.com>
References: <6be19a38bd72edf8a90f1d58b53ae9dc0ace8c1a.1797568681.git.xuyuqiabc@gmail.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============1784003784050869161==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1247731/

---Test result---

Test Summary:
CheckPatch                    FAIL      1.37 seconds
VerifyFixes                   PASS      0.07 seconds
VerifySignedoff               PASS      0.07 seconds
GitLint                       PASS      0.23 seconds
SubjectPrefix                 FAIL      0.07 seconds
BuildKernel                   PASS      31.66 seconds
CheckAllWarning               PASS      35.25 seconds
CheckSparse                   PASS      37.91 seconds
BuildKernel32                 PASS      31.29 seconds
CheckKernelLLVM               PASS      34.93 seconds
TestRunnerSetup               PASS      755.27 seconds
TestRunner_l2cap-tester       PASS      15.64 seconds
TestRunner_iso-tester         PASS      13.21 seconds
TestRunner_bnep-tester        PASS      3.18 seconds
TestRunner_mgmt-tester        PASS      88.94 seconds
TestRunner_rfcomm-tester      PASS      4.53 seconds
TestRunner_sco-tester         PASS      5.61 seconds
TestRunner_ioctl-tester       PASS      4.68 seconds
TestRunner_mesh-tester        PASS      4.52 seconds
TestRunner_smp-tester         PASS      4.34 seconds
TestRunner_userchan-tester    PASS      3.23 seconds
TestRunner_6lowpan-tester     PASS      4.41 seconds
IncrementalBuild              PASS      28.81 seconds

Details
##############################
Test: CheckPatch - FAIL
Desc: Run checkpatch.pl script
Output:
[net,v2,1/1] 6lowpan: validate the headers used by IPHC compression
WARNING: Non-standard signature: Assisted-by:
#158: 
Assisted-by: LLM

ERROR: Unrecognized email address: 'LLM'
#158: 
Assisted-by: LLM

total: 1 errors, 1 warnings, 0 checks, 96 lines checked

NOTE: For some of the reported defects, checkpatch may be able to
      mechanically convert to the typical style using --fix or --fix-inplace.

/home/runner/work/bluetooth-next/bluetooth-next/src/patch/15106220.patch has style problems, please review.

NOTE: Ignored message types: UNKNOWN_COMMIT_ID

NOTE: If any of the errors are false positives, please report
      them to the maintainer, see CHECKPATCH in MAINTAINERS.


##############################
Test: SubjectPrefix - FAIL
Desc: Check subject contains "Bluetooth" prefix
Output:
"Bluetooth: " prefix is not specified in the subject


https://github.com/bluez/bluetooth-next/pull/1413

---
Regards,
Linux Bluetooth


--===============1784003784050869161==--
