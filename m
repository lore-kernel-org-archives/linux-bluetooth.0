Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797715447;
	b=5hYqlH80mbQUsgKNtiDVkvQhjFv0x7WwNdwGjblapeI1QlqJkSPoP3Q9PaoJEA7/mr2Y
	 ZSQ2oZnqnGWMy63NGrxN/RTdHBqrOyqEGVD01/vdE+HEJwAOfn0Goyl18SghsLvpQ6NaD
	 vvYvi/JI3U9SE4qMnXBY/DGa6A+T88PY2kYoZ62Ocqm2Ex8eyv4BCgQBSfuRy72XLN7aA
	 Uzd3NHJt9+FwMaHWGAvfjC+jVR4lldlzrMpwpBP4QUqflW31nLRvhN8zHR40Gxp5b0aVj
	 tBH4O5hDB61GRS7YwIJCC2aPw4ybgPKwKZmoTgBunWi9IFthCHQP8yu/JEVvIfL+oag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797715447;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=wmSXODh8G3WWtzECuuM9kzg5A1u0Ea1dwxqZirMZJKQ=;
	b=f/D8DSSQ11WjKYTuqL9QFy9ddrdWxd4dzdBQ7MohCcWdSfd3oB9Y4r0E+2mKnvwrPyhA
	 NPW6X5eDGbtS7aZTu2fTiA2y4UCHxqJUzVkxX5cOLVvPEshkn9tQbyNwf/TGMusjzsH7k
	 gDqJsgXA0vwm2Bft/YYs+Pv+vw/txeWaQEcZaceTztTxKc00714B3FGZj1gPAZWR+IKqT
	 36JkmHY7wzVSS7HGBKvFj2+ZcU3Tlfy1T+ls6DDWQKWem1VcpiGbSnCf5p87FJiAnLWha
	 xniWI7qwHuPyO8+JkH7k6Xof0vdnxYtasKSVgBBDeGZVvbpsLgoWRS+/Y28k2plrqwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AhXXh063;
	arc=none smtp.remote-ip=209.85.210.170
Received: from mail-pf1-f170.google.com (mail-pf1-f170.google.com [209.85.210.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5181D606A32F
	for <linux-bluetooth@vger.kernel.org>; Sat, 19 Dec 2026 21:24:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5181D606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AhXXh063
Received: by mail-pf1-f170.google.com with SMTP id d2e1a72fcca58-8b4c8b51b58so2289661b3a.1
        for <linux-bluetooth@vger.kernel.org>; Sat, 19 Dec 2026 13:24:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797715447; x=1798320247; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=wmSXODh8G3WWtzECuuM9kzg5A1u0Ea1dwxqZirMZJKQ=;
        b=AhXXh0637T1LNuntuzwNB5f5YP8p702sVoSEnX5vkzclK0AqQbUCKRnaei+aSn7JS5
         myD+wXqMqJbUBXr7mKc/T6MLbfRMOOkWeapR5CeQXHnMiW3ggIeTD9gZsqjgA6Bta0EF
         Pv3f0ROvrGNe6IIzDvu+nPrxSThmIWvyyVPtDx2mc4YB8evOHdfkn86hLSkE3c6SDcTP
         /RkOkb1N3M2PGBk7q8KhOfkRbvGNUX5csB5YFde/Gohk6t2mfjdTyzU4chB3gP44Ytvj
         Xhto8EHDQMN62gICAEt7V/I5IrDt9w38W2f3gjBLqnYkmDMO0hWqK6DfN45t/FBqDrsH
         HflA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797715447; x=1798320247;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=wmSXODh8G3WWtzECuuM9kzg5A1u0Ea1dwxqZirMZJKQ=;
        b=w9zUdxttYXoXhEbTEAHQbTtf1YuX67+JXp3bh0cRUKPs05Z2v+1xifIBDSSkYtkx2l
         NZuOXH3pCmWl9rdgA91JmVftTRzhT76IgFk0Su5H1MxSxlIKOcbu2pTPo3nRkjZHY/0w
         fMI2SWPWW4AfhhUUqAPbaHmHnFYDh56JhQtIa37rEtjjiAvRuu5HqDurEe1yF+5X222/
         V0HULdslPMmjAmsmWN2s3J0U0yS2mJmawYlaV40E2IkOdI89EBJXHHz0ZCtUdBZu31Xb
         2osG3NSDuvWmUx0eY1pwzcrKQjJyphjWgQOTvdVAnD2qMicHy6rzRWymq7bEB16yPTf0
         Ie/g==
X-Gm-Message-State: AB4q+uE0UnToz8BACsnpzIYknBeyjvxSRuEYtdjg6y2z5IqXNEGnh35a
	isDIp5EdDjwLIZppFceOszIpQHg2TriGkgGcItZilKmrse1nwaYAJSB6SyRA/2Xo
X-Gm-Gg: AZFdTZfociKv4vxizNd5VxRQPqREKhOo8ZvrLI7qDGUtyv+G4dNwMqSXtMZcbMd7ZPI
	bd6sl4z5TwnqxQ6Wd1yKTZawPTcND5+olH3+oG6d85UeQ9TF6LZiwdX90p+OI1fWlhCruvuUCVr
	KwdkzWFiM1CJw12QmTXtnWLlm7qd2SUqZ3o7aXtu2q3wnvy6GUtlIQ/zPt96pmzeKrT1TVktnTD
	qi6eEZ/7pmJJXwI2MDhqAgKdG6//gnGgyY12DLTH/RWcAfX08gqtGItgSOUI4I66mehb7W9TDRU
	05+wAEBcKMzQ7zFnsRsS6rNwaaiGzAiQoT3n9qC9n189T8in379Nfx/gOp2euBLSN6tSCGGndhE
	pkgvnfYVfKlYxKVXuneEqemZkiQDL/GWIbHMJ9ztB0PAcDrAzBs4PlIl37FcUiQNlt1JCnIRKGG
	uuIcCnOTYjLcmhSQPX/v8/Tc3mplMl2PVV9npCxkJb6zvm/4q/RfxGTCRxd25d7rc7nUQaKf4gf
	pxpb2WuspJvR9FVOSS8KzF2bFKb3IscFAs/MVqG4Oe587bqw/TjSlfdhp0kepufcWCmi/bGgnuP
	FRSw6TBkW0VQVzEkkie2zR5rwiiyic6igUOzELyvGTPXRu0/vIDC+V+zSdIzyQ==
X-Received: by 2002:a05:6a00:348d:b0:8f2:3c99:cc7a with SMTP id d2e1a72fcca58-8f2460c9eadmr2305103b3a.12.1797715446601;
        Sat, 19 Dec 2026 13:24:06 -0800 (PST)
Received: from [172.17.0.2] (ec2-3-42-157-177.us-west-2.compute.amazonaws.com. [3.42.157.177])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623a8b5sm1899011b3a.9.2026.12.19.13.24.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 13:24:06 -0800 (PST)
Message-ID: <6b26f5f6.dc44fddb.3c90d3.4a30@mx.google.com>
Date: Sat, 19 Dec 2026 13:24:06 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============1240268994956220604=="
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
To: linux-bluetooth@vger.kernel.org, deepspace185@gmail.com
Subject: RE: net: check linear skb access and type Bluetooth reads
In-Reply-To: <20261219181423.3038-2-deepspace185@gmail.com>
References: <20261219181423.3038-2-deepspace185@gmail.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============1240268994956220604==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1249025/

---Test result---

Test Summary:
CheckPatch                    PASS      3.92 seconds
VerifyFixes                   PASS      0.06 seconds
VerifySignedoff               PASS      0.05 seconds
GitLint                       FAIL      1.37 seconds
SubjectPrefix                 FAIL      0.34 seconds
BuildKernel                   PASS      20.21 seconds
CheckAllWarning               PASS      23.57 seconds
CheckSparse                   WARNING   24.95 seconds
BuildKernel32                 PASS      20.50 seconds
CheckKernelLLVM               PASS      21.69 seconds
TestRunnerSetup               PASS      478.16 seconds
TestRunner_l2cap-tester       PASS      14.26 seconds
TestRunner_iso-tester         PASS      11.58 seconds
TestRunner_bnep-tester        PASS      3.10 seconds
TestRunner_mgmt-tester        PASS      84.46 seconds
TestRunner_rfcomm-tester      PASS      4.39 seconds
TestRunner_sco-tester         PASS      5.39 seconds
TestRunner_ioctl-tester       PASS      4.44 seconds
TestRunner_mesh-tester        PASS      4.39 seconds
TestRunner_smp-tester         PASS      4.26 seconds
TestRunner_userchan-tester    PASS      3.16 seconds
TestRunner_6lowpan-tester     PASS      4.33 seconds
IncrementalBuild              PASS      39.25 seconds

Details
##############################
Test: GitLint - FAIL
Desc: Run gitlint
Output:
[RFC,net-next,v2,1/7] net: skbuff: bound typed reads and pulls to the linear head

1: T1 Title exceeds max length (81>80): "[RFC,net-next,v2,1/7] net: skbuff: bound typed reads and pulls to the linear head"
[RFC,net-next,v2,2/7] Bluetooth: btintel: parse FSEQ information as typed records

1: T1 Title exceeds max length (81>80): "[RFC,net-next,v2,2/7] Bluetooth: btintel: parse FSEQ information as typed records"
[RFC,net-next,v2,3/7] Bluetooth: btusb: use typed accesses for Qualcomm vendor headers

1: T1 Title exceeds max length (86>80): "[RFC,net-next,v2,3/7] Bluetooth: btusb: use typed accesses for Qualcomm vendor headers"
[RFC,net-next,v2,4/7] Bluetooth: inspect device dump control records without pulling

1: T1 Title exceeds max length (84>80): "[RFC,net-next,v2,4/7] Bluetooth: inspect device dump control records without pulling"
[RFC,net-next,v2,6/7] Bluetooth: RFCOMM: couple frame and control reads to their types

1: T1 Title exceeds max length (86>80): "[RFC,net-next,v2,6/7] Bluetooth: RFCOMM: couple frame and control reads to their types"
##############################
Test: SubjectPrefix - FAIL
Desc: Check subject contains "Bluetooth" prefix
Output:
"Bluetooth: " prefix is not specified in the subject
"Bluetooth: " prefix is not specified in the subject
##############################
Test: CheckSparse - WARNING
Desc: Run sparse tool with linux kernel
Output:
net/bluetooth/hci_event.c: note: in included file (through include/net/bluetooth/hci_core.h):


https://github.com/bluez/bluetooth-next/pull/1421

---
Regards,
Linux Bluetooth


--===============1240268994956220604==--
