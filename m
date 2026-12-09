Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796827805;
	b=kHNy0mdWkS0k/rqPvU+yGc5Jlx9oEdGfjwpCBKIseVwX44LJ/2Dx1Wcp1ztOwv7ckfvJ
	 X7MKolPJMJjUIMeTcN3YO0BZfsp8yGIgOWbKZZh3kOa/MtfpgHoMayAlZ9GIC1jSPit7k
	 RJy57R+ItQihS5xnyhH21hdRSRP0RL218mq9iahiWeF32aNzF4dfUhjEnqf08MUGEvf9S
	 iAqNqdJ7Joe4op1CQxh0X+x60sFFjyT0+rKcXqFfHpqonCUIVoNKzXsNk80Ou9RMufs2x
	 gjOVmWX0aM3djur31J8lgene06ygQNpiFNoAQ0GTI07sVHsKWhdYy8NJAJsmj53UCGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796827805;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=lA6rjAc8QjaBfSrMU6/Cyurr8WkszESdAw2KsaubAvs=;
	b=mHgk36+6gYEWmr3TWUQHcKSHR8IBnCSvGDPQXzfzDsB4n5R476ydG3BcQFdcjFXJgBP4
	 utAcgmH8T858M1AcP4h6NUy1vYDkOpCycKDdclHGD/TY5zewHPPqgwiKKLmLMh+LCaemA
	 2bkszci5Z1ME/ix6xItaoBA9+fSIDCXkhsowVNE2XydUDCTbs0cccyEt0Z1bCeHLrDAld
	 AnKYHDVfyGt6g2JAty7I/A6MUt3Vcvgs+tl6ExAtDBQiM+nise7KkqlJE5fbzSZvuVom6
	 bc0NpFO4rk5dPAPg3YzxIkS/2gr+LTcI4ExVt8kXwUsmT4qHIKVWNAasczXz8E4ckOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LwudGV9x;
	arc=none smtp.remote-ip=209.85.222.181
Received: from mail-qk1-f181.google.com (mail-qk1-f181.google.com [209.85.222.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1962606A33B
	for <linux-bluetooth@vger.kernel.org>; Wed,  9 Dec 2026 14:50:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1962606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LwudGV9x
Received: by mail-qk1-f181.google.com with SMTP id af79cd13be357-949664ee41cso128017885a.3
        for <linux-bluetooth@vger.kernel.org>; Wed, 09 Dec 2026 06:50:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796827804; x=1797432604; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=lA6rjAc8QjaBfSrMU6/Cyurr8WkszESdAw2KsaubAvs=;
        b=LwudGV9xm8nbnQO8Adxfn3mbksEx29GbhAS84bz8y9L8pI+C08HhpeenRywUzfevYa
         zhtY3iT1u5kHYqBUCnTQwKY1yLG7Vm5kdKUfSadixcJcUvaF4rSuOf15cL8bhDPGJX4x
         6LEO73JW5uagHK5ZqRC+7B3fqWjhzowRfUxTRsOmtEpDZSOtejkgSek79yrXZuJUHy3k
         BbUSps/PdCt/vdLw9zGb8/Xe2trmZV3RAZsk+xdK2VdX6b1RxeW4I8AwATBpH9RVMtOL
         FLcbqQrzXh2lHvSqnje/H7/fVQDPooe+bDocXcsqhlR74OP6aqDSjep0QowrIKDUvID6
         qpZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796827804; x=1797432604;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=lA6rjAc8QjaBfSrMU6/Cyurr8WkszESdAw2KsaubAvs=;
        b=PlWe88PUfPigtZ8/TJfRIDGLe2a6X7lslHCme38vxXF33Lhdv57E1JkAvSjhrViaLE
         UDFUBm4wVdIb1EzLVJQNG/R/UsrQk0jQyknyVxEt1kQTfVo3vt4ADlH3sNGHSRdjpzKp
         HriSf3RuJrg3ebCR1mG0MAU5RYHjGyqkp8+MVJ66hnZKkheLioacgXdCFNSH7D+wjQen
         PR9VgS4wKHeG3jSp4BgXu7eaUCXroMPhd+sx8daNsSBHuFP0xEmsJxU+xfkpTDHM5Mh/
         cU/hRY+6jUdCV19DX6LK/wSkl3W+wZi1l2HnWaPJrTC8eJlc7+csZluZUtqBmEyQv6+i
         GNSA==
X-Gm-Message-State: APuU4Z80kqizpOhijl4KvAhou9amZhnNF2p5rDnhpGXmJzUVdImjGT3i
	j/zx1lSwbcntou18nAErGohcoVFUPOwdm2fBHOgpiVJYDe6OjocgRUEhxtZi9A==
X-Gm-Gg: AZFdTZfNmOV5ZsfqN6jHKK1L/eLovpTnKe0SzpcjPWuQ8RCC5U4BZQKjgbP+AKNCD77
	EU4rDzW3xksp8WZDJLFXl/fcphzWbYIgVcBl/d3jE0l6DDQ03HlhX/XqnZ6b/cWiNCOIHC0viDW
	giT5/9cjCoatD44U33gBmg1kM4cCNhzHpJOb5aKzhzGzdaTm8LFEHRy1lnwh9L9c28Zjm8OL2D+
	ru2N7uYEdLQKz6yiLV3jGjpZ2LfgGojZXTlQhb0+7n0RgXt+Onh1dAG9FXOpIP9SBzbN+1dsz8g
	YYfSasgUHvColGUkpQ/eTwxJew7+xDP9fYky8OYVyXQTeOSWFQvZLbp5vgpgv7zUEiF2i4V2iNn
	0n4I6GPjD70v9S4lXJOZWlb00DmpPUWpKV4rHxyXSzxSWMBB2epy/UyVAd6bEGQ3oYwI7KWWnpd
	+lHsWaop+RuPDzfyrW96uR9Rg0QGZ3KUO/YGtDTYYzHgctRAlMcbPcHiCYRa2Wu0jKRW8wNOHov
	kRMaXW8ZRpyP4tlF3OMJ2Kj1WOoeM1Zly8g5CrmHNrlvq6+CBQX5JgULeJGFwRx7w==
X-Received: by 2002:a05:620a:17ab:b0:94a:73ca:671f with SMTP id af79cd13be357-94ac2d3ea52mr507636685a.38.1796827803842;
        Wed, 09 Dec 2026 06:50:03 -0800 (PST)
Received: from [172.17.0.2] ([172.190.119.135])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ac4425e96sm193107385a.17.2026.12.09.06.50.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:50:03 -0800 (PST)
Message-ID: <6b196a9b.154b9e68.36c86e.4833@mx.google.com>
Date: Wed, 09 Dec 2026 06:50:03 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============3753244512917825924=="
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
To: linux-bluetooth@vger.kernel.org, rolandschober1968@gmail.com
Subject: RE: Bluetooth: Periodic advertising and PAwR over MGMT
In-Reply-To: <20261209135847.692804-2-rolandschober1968@gmail.com>
References: <20261209135847.692804-2-rolandschober1968@gmail.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============3753244512917825924==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1237083/

---Test result---

Test Summary:
CheckPatch                    FAIL      8.83 seconds
VerifyFixes                   PASS      0.12 seconds
VerifySignedoff               PASS      0.12 seconds
GitLint                       PASS      1.97 seconds
SubjectPrefix                 PASS      0.70 seconds
BuildKernel                   PASS      31.35 seconds
CheckAllWarning               PASS      35.08 seconds
CheckSparse                   WARNING   38.01 seconds
BuildKernel32                 PASS      30.84 seconds
CheckKernelLLVM               PASS      35.31 seconds
TestRunnerSetup               PASS      753.59 seconds
TestRunner_l2cap-tester       PASS      15.43 seconds
TestRunner_iso-tester         PASS      13.15 seconds
TestRunner_bnep-tester        PASS      3.18 seconds
TestRunner_mgmt-tester        PASS      89.05 seconds
TestRunner_rfcomm-tester      PASS      4.54 seconds
TestRunner_sco-tester         PASS      5.67 seconds
TestRunner_ioctl-tester       PASS      4.67 seconds
TestRunner_mesh-tester        PASS      4.50 seconds
TestRunner_smp-tester         PASS      4.37 seconds
TestRunner_userchan-tester    PASS      3.24 seconds
TestRunner_6lowpan-tester     PASS      4.47 seconds
IncrementalBuild              PASS      96.14 seconds

Details
##############################
Test: CheckPatch - FAIL
Desc: Run checkpatch.pl script
Output:
[RFC,v8,1/6] Bluetooth: hci: Add Periodic Advertising with Responses definitions
WARNING: Non-standard signature: Assisted-by:
#131: 
Assisted-by: Claude:claude-fable-5-2

ERROR: Unrecognized email address: 'Claude:claude-fable-5-2'
#131: 
Assisted-by: Claude:claude-fable-5-2

total: 1 errors, 1 warnings, 89 lines checked

NOTE: For some of the reported defects, checkpatch may be able to
      mechanically convert to the typical style using --fix or --fix-inplace.

/home/runner/work/bluetooth-next/bluetooth-next/src/patch/15071010.patch has style problems, please review.

NOTE: Ignored message types: UNKNOWN_COMMIT_ID

NOTE: If any of the errors are false positives, please report
      them to the maintainer, see CHECKPATCH in MAINTAINERS.


[RFC,v8,2/6] Bluetooth: hci_sync: Disable PA before power off clears the sets
WARNING: Non-standard signature: Assisted-by:
#171: 
Assisted-by: Claude:claude-fable-5-2

ERROR: Unrecognized email address: 'Claude:claude-fable-5-2'
#171: 
Assisted-by: Claude:claude-fable-5-2

total: 1 errors, 1 warnings, 0 checks, 181 lines checked

NOTE: For some of the reported defects, checkpatch may be able to
      mechanically convert to the typical style using --fix or --fix-inplace.

/home/runner/work/bluetooth-next/bluetooth-next/src/patch/15071011.patch has style problems, please review.

NOTE: Ignored message types: UNKNOWN_COMMIT_ID

NOTE: If any of the errors are false positives, please report
      them to the maintainer, see CHECKPATCH in MAINTAINERS.


[RFC,v8,3/6] Bluetooth: MGMT: End an advertising command for its instance only
WARNING: Non-standard signature: Assisted-by:
#136: 
Assisted-by: Claude:claude-fable-5-2

ERROR: Unrecognized email address: 'Claude:claude-fable-5-2'
#136: 
Assisted-by: Claude:claude-fable-5-2

total: 1 errors, 1 warnings, 0 checks, 48 lines checked

NOTE: For some of the reported defects, checkpatch may be able to
      mechanically convert to the typical style using --fix or --fix-inplace.

/home/runner/work/bluetooth-next/bluetooth-next/src/patch/15071012.patch has style problems, please review.

NOTE: Ignored message types: UNKNOWN_COMMIT_ID

NOTE: If any of the errors are false positives, please report
      them to the maintainer, see CHECKPATCH in MAINTAINERS.


[RFC,v8,4/6] Bluetooth: MGMT: Add Add Periodic Advertising Parameters command
WARNING: Non-standard signature: Assisted-by:
#235: 
Assisted-by: Claude:claude-fable-5-2

ERROR: Unrecognized email address: 'Claude:claude-fable-5-2'
#235: 
Assisted-by: Claude:claude-fable-5-2

total: 1 errors, 1 warnings, 0 checks, 1162 lines checked

NOTE: For some of the reported defects, checkpatch may be able to
      mechanically convert to the typical style using --fix or --fix-inplace.

/home/runner/work/bluetooth-next/bluetooth-next/src/patch/15071014.patch has style problems, please review.

NOTE: Ignored message types: UNKNOWN_COMMIT_ID

NOTE: If any of the errors are false positives, please report
      them to the maintainer, see CHECKPATCH in MAINTAINERS.


[RFC,v8,5/6] Bluetooth: MGMT: Add Add Periodic Advertising Data command
WARNING: Non-standard signature: Assisted-by:
#142: 
Assisted-by: Claude:claude-fable-5-2

ERROR: Unrecognized email address: 'Claude:claude-fable-5-2'
#142: 
Assisted-by: Claude:claude-fable-5-2

total: 1 errors, 1 warnings, 0 checks, 235 lines checked

NOTE: For some of the reported defects, checkpatch may be able to
      mechanically convert to the typical style using --fix or --fix-inplace.

/home/runner/work/bluetooth-next/bluetooth-next/src/patch/15071013.patch has style problems, please review.

NOTE: Ignored message types: UNKNOWN_COMMIT_ID

NOTE: If any of the errors are false positives, please report
      them to the maintainer, see CHECKPATCH in MAINTAINERS.


[RFC,v8,6/6] Bluetooth: MGMT: Add PAwR subevent data and response reports
WARNING: Non-standard signature: Assisted-by:
#161: 
Assisted-by: Claude:claude-fable-5-2

ERROR: Unrecognized email address: 'Claude:claude-fable-5-2'
#161: 
Assisted-by: Claude:claude-fable-5-2

total: 1 errors, 1 warnings, 0 checks, 560 lines checked

NOTE: For some of the reported defects, checkpatch may be able to
      mechanically convert to the typical style using --fix or --fix-inplace.

/home/runner/work/bluetooth-next/bluetooth-next/src/patch/15071015.patch has style problems, please review.

NOTE: Ignored message types: UNKNOWN_COMMIT_ID

NOTE: If any of the errors are false positives, please report
      them to the maintainer, see CHECKPATCH in MAINTAINERS.


##############################
Test: CheckSparse - WARNING
Desc: Run sparse tool with linux kernel
Output:
net/bluetooth/hci_event.c: note: in included file (through include/net/bluetooth/hci_core.h):


https://github.com/bluez/bluetooth-next/pull/1326

---
Regards,
Linux Bluetooth


--===============3753244512917825924==--
