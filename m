Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798410231;
	b=JYftIXedxys4hEDv7zu2AqWvYoGeHH91c4uv3bkYw256YtX1jdeQFQ4J3opST2AqnQ34
	 a2oDJagUR63ZUhqNz09WhDnoIfoKsGqkXhQeNK1DRIegHj8y6zMTMQgToHNGQ2GX5YDUa
	 qf4lxq6XjGA+hMGUSur4RI0NOy0aiB5cQw343byQtZkiWyCxgnoP9efbfg+FxsS6sMy1d
	 ATYavktK3nVv20Tlk5WBiHpaLOy1h2hEjihJ4QbAn1bPaEZ8EaBPGOtwiifY5e4LQdNZh
	 NswCIqABAnzca1g/aMHNH1435FfEZv1aco0MABXYFpVHe/IDQYxIyok4+Navn6nXWgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798410231;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=oZhFxRCKWcFZV52ARHhboxiPOAQ+Mwp0smrpXQd2yxY=;
	b=gruTibQ9zWPDk3XtTi9QWJU2ZmxyXT02Y4s7cMQ5JdkFq8omqFNGxTfpTlnWe3n0JyeO
	 P4tmbonG8EJ7EO/8dya1iHSiMUv7C5N4tw1Amo+Z9os9BRGh/yzjBlrILV9rQujUT1y7i
	 BXfc1uqr6cjZAVjxDLj/c/QOIJhbwU/94KKuZ3bxE6cnnvJleRnGuLaniXeQUjVfkE+y6
	 EWeFerdX2B6POyd9qwHgPDtVhHqSJgX4bUla36/NHBHDDjlDjcWOdV2ZmMosISh3SV+v7
	 RcM3sc/rnP3h+aty3PEHkyQND01vv3ZNGr4yeR81p70WCDTX+pJBAjfiiTXVGF4TH4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="pP/cXwgQ";
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 322F6606A31F
	for <linux-bluetooth@vger.kernel.org>; Sun, 27 Dec 2026 22:23:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 322F6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pP/cXwgQ
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38431138772so5801404eec.1
        for <linux-bluetooth@vger.kernel.org>; Sun, 27 Dec 2026 14:23:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798410230; x=1799015030; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=oZhFxRCKWcFZV52ARHhboxiPOAQ+Mwp0smrpXQd2yxY=;
        b=pP/cXwgQrxo6OcSFjIT5/YVFAZHWrHRXX1LKGW746o7dtf591f6BcY2hjEmPvw83ex
         KwziCbd52qayYOF//0H75p+H4NNFsIGhzsI7MxQ/ztkLFCXsTF1zSJm7KPYu5P6rrxXn
         pwzTwFN4HPm0ix4IFtOjgoBuzDPYFeq86qXdkWxiEn4OfaZF8/toRRXnbYqklzHgVFXM
         lKzqI+bd9/PkZAjKRTLM0Mh/jSd8mr37GZ9VEkcqKzC/XeGJOsCZEbBSlZaeSVsyCK+i
         ryPPqzXyvyPV59zehqy7IdXFD1skpAL3ordoFGMsb5du81gJ4tSkmTEQECmfRyZ9i2vd
         dBEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798410230; x=1799015030;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=oZhFxRCKWcFZV52ARHhboxiPOAQ+Mwp0smrpXQd2yxY=;
        b=AZE2nv2qT4G9BlYhHFwO9lCqRgR2vj5FFnGBoMBGKI5M2RMNDtR85MrCfq4Mf+8p7M
         bUsLN/GTOOdzLGWmCezOL7O6oDJABTED2YiA973Og5ZOl6QS3tINftlpg8Nya8tKijCd
         cgfeoq5F3hNfVj6+QWViBUkXPtWYnbHhlt5yOURWyc/HJ4LyS53AdCYFpNRVqQTxutXy
         nBgdmqQScXV7B541Y6JaGKjMnEfooyEoolIdN4+Douvy9tMo2SetsH6fz6wEquHvj9bG
         +r93y2i/tFWNlzdLvbrVXU891FEQvFYuZjp/WKabLm2eo1+89WIRu9zLDSNwW8iLTPxR
         P4Rg==
X-Gm-Message-State: AB4q+uHmVMbd7p5PM3xmD389SMiKgrin2MhDTx7kYMIJoHf4waaGN/pJ
	WPEMHhoIZzF6Vz7p+CBAzJ3EBhwSTNQuUtIqi/SC2VS15FD9AXlYU1jPcXoF2g==
X-Gm-Gg: AZFdTZeoaxoZWD7TytICFAkrolI/QFsVzH2vjPNhOwEIP+91TiaPO+KdjI28jkIup6K
	Ag0TWi1YaJf4imachAZ2J6kA/Ulevnrn05I522H1B2yWnyheZXBdvmpSjEGGG2zmPtVflOy4Bxm
	+4zVV6J76RQm/V/K8YE3GA6VnL+LSuqXALydgPjqeYLtcbEKDb0xiTSidvNKbDVv8+qAt3akAds
	UBh9cb3AzJTbHes1gFRcrk1iklF+XCOPqy2B8W1jXay29LDFgKRldhs5KV6BUmzOQuD6S+tdYu8
	6Tj/MlTwplZ+nR2CPp0qXP2xiO+IhJLPk1B+euMb+qNbBbvpRGj0wImrr61mUfjM5gtTxGdTZuc
	wXBImLbAQOPp7nogZS86ZQ75RSTnpCQgwEIvOOKS5VbeosD9NThpuuoauC6n3kaya0Yaz11UWU1
	HBwvgbNLywA0pF9MQ68hV2WXjzNTOzNxE/ivyP8mC7ahieXk6JHiahoxFFEFJp/9F7ZOHPQNDry
	NRkYFvGf18edP9GwSD+BvV5Syy8Z5dGDSOnoO/EQheEwVADwsxt2O5OtKxrDq0YT3l87y4UQqON
	NwdT5dSX
X-Received: by 2002:a05:693c:881a:20b0:38d:2f4f:52a6 with SMTP id 5a478bee46e88-38d2f4f56e0mr8167160eec.31.1798410230124;
        Sun, 27 Dec 2026 14:23:50 -0800 (PST)
Received: from [172.17.0.2] ([128.24.163.92])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d2cc2384esm29605990eec.9.2026.12.27.14.23.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 14:23:49 -0800 (PST)
Message-ID: <6b318ff5.bb34c22c.139cda.94d1@mx.google.com>
Date: Sun, 27 Dec 2026 14:23:49 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============5658228952511928105=="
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
To: linux-bluetooth@vger.kernel.org, dmitry.baryshkov@oss.qualcomm.com
Subject: RE: arm64: dts: qcom: enable WiFi/BT on SM8350 HDK
In-Reply-To: <20261227-sm8350-wifi-v3-1-855d557c8922@oss.qualcomm.com>
References: <20261227-sm8350-wifi-v3-1-855d557c8922@oss.qualcomm.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============5658228952511928105==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1254879/

---Test result---

Test Summary:
CheckPatch                    FAIL      3.83 seconds
VerifyFixes                   PASS      0.10 seconds
VerifySignedoff               PASS      0.09 seconds
GitLint                       FAIL      1.37 seconds
SubjectPrefix                 FAIL      0.44 seconds
BuildKernel                   PASS      29.87 seconds
CheckAllWarning               PASS      33.42 seconds
CheckSparse                   PASS      35.36 seconds
BuildKernel32                 PASS      29.16 seconds
CheckKernelLLVM               PASS      29.46 seconds
TestRunnerSetup               PASS      675.71 seconds
TestRunner_l2cap-tester       PASS      17.30 seconds
TestRunner_iso-tester         PASS      24.88 seconds
TestRunner_bnep-tester        PASS      3.08 seconds
TestRunner_mgmt-tester        PASS      87.25 seconds
TestRunner_rfcomm-tester      PASS      4.40 seconds
TestRunner_sco-tester         PASS      5.45 seconds
TestRunner_ioctl-tester       PASS      4.51 seconds
TestRunner_mesh-tester        PASS      4.40 seconds
TestRunner_smp-tester         PASS      4.25 seconds
TestRunner_userchan-tester    PASS      3.12 seconds
TestRunner_6lowpan-tester     PASS      4.33 seconds
IncrementalBuild              PASS      29.37 seconds

Details
##############################
Test: CheckPatch - FAIL
Desc: Run checkpatch.pl script
Output:
[v3,5/5] arm64: dts: qcom: sm8350-hdk: describe WiFi/BT chip
WARNING: Prefer a maximum 75 chars per line (possible unwrapped commit description?)
#230: 
ath11k_pci 0000:01:00.0: chip_id 0x0 chip_family 0xb board_id 0x6 soc_id 0x400c0110

total: 0 errors, 1 warnings, 162 lines checked

NOTE: For some of the reported defects, checkpatch may be able to
      mechanically convert to the typical style using --fix or --fix-inplace.

/home/runner/work/bluetooth-next/bluetooth-next/src/patch/15129117.patch has style problems, please review.

NOTE: Ignored message types: UNKNOWN_COMMIT_ID

NOTE: If any of the errors are false positives, please report
      them to the maintainer, see CHECKPATCH in MAINTAINERS.


##############################
Test: GitLint - FAIL
Desc: Run gitlint
Output:
[v3,5/5] arm64: dts: qcom: sm8350-hdk: describe WiFi/BT chip

28: B1 Line exceeds max length (83>80): "ath11k_pci 0000:01:00.0: chip_id 0x0 chip_family 0xb board_id 0x6 soc_id 0x400c0110"
29: B1 Line exceeds max length (144>80): "ath11k_pci 0000:01:00.0: fw_version 0x110c80c8 fw_build_timestamp 2021-05-25 21:43 fw_build_id WLAN.HSP.1.1.c3-00200-QCAHSPSWPL_V1_V2_SILICONZ-1"
33: B1 Line exceeds max length (124>80): "bus=pci,vendor=17cb,device=1103,subsystem-vendor=17cb,subsystem-device=0108,qmi-chip-id=0,qmi-board-id=6,variant=QC_8350_HDK"
##############################
Test: SubjectPrefix - FAIL
Desc: Check subject contains "Bluetooth" prefix
Output:
"Bluetooth: " prefix is not specified in the subject
"Bluetooth: " prefix is not specified in the subject
"Bluetooth: " prefix is not specified in the subject
"Bluetooth: " prefix is not specified in the subject
"Bluetooth: " prefix is not specified in the subject


https://github.com/bluez/bluetooth-next/pull/1457

---
Regards,
Linux Bluetooth


--===============5658228952511928105==--
