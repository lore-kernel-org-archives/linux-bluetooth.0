Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798212501;
	b=THf4jDg9TkBClp9T/rH/PweNTDBZofPCAo81CWVQ9jWwnD+BvcjUc0VW1z8+isq28IR5
	 GAYPJohYLJ6gvc7WSL0tUFpTaFJWthV7rIbnfFVuH62cPA4dj7DoXSuTtBnd+iWJy/Uy1
	 E2y86Q/4I9gbzQ01VntrAk2/XUS3znWPjs7Pidmar3tk+GLORVWRfVRBkdqoz8mytiYEg
	 l/ZZNXJ9yFGeWts54EIeRUCM886V0oMf/pVCcuc51ujMWcakS93r06Czzb/QfAd6S+/xT
	 yp+341oNfDCsUml1toy9CZHZm2NJjqZhvBTnVXwYMzbgZbuLVRJmjSp3H9Ja9GjQ6Gg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798212501;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=x2fYFBXYYwPeyC+Zq+eJSuYP3HdWGDSG1Ktkp40X48o=;
	b=ee9dBvQ6WR+LTauck/m1pRVGtzP5sChbQpJwg07D6xJT0xwt63BBxGz9od0iyhxOvoVD
	 YaU7FnKIHuZmhIdgClsA6BuOL1DtglI0LqCybGR40a2lhzl9qnBiBlVa07lXrc4wKomJF
	 XHYFkznF3bnd9H+epo3cGI2baDh+ndIAddcpEMZ6R16Hm53cIxja0S5Nnjf5ScyV1OXRB
	 tQVDqFWPCK0sXbyCkSiJ3KZA6eEVaeHA+23g8uVz1YbuTSHQ4ddRx9goGbW2Fg193Dfwq
	 2TnumbeccZBDi9tW3ptucz+pzFcfq1gl9q/TgIxWC2lTCbHhb+6eHMYriqzuKWJ7UUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ijFO2idq;
	arc=none smtp.remote-ip=209.85.215.181
Received: from mail-pg1-f181.google.com (mail-pg1-f181.google.com [209.85.215.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1F44606A31F
	for <linux-bluetooth@vger.kernel.org>; Fri, 25 Dec 2026 15:28:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1F44606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ijFO2idq
Received: by mail-pg1-f181.google.com with SMTP id 41be03b00d2f7-ce1525052a1so1319476a12.2
        for <linux-bluetooth@vger.kernel.org>; Fri, 25 Dec 2026 07:28:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798212500; x=1798817300; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=x2fYFBXYYwPeyC+Zq+eJSuYP3HdWGDSG1Ktkp40X48o=;
        b=ijFO2idq9nGU/d2ezSKWadTAKMrDS9QrlQ0ddeWVm3nr9VehexJi/rXSL7CB7atYu1
         7fBlN8KIyl92eA618tJhlN+FtJAwoth8w/YeWiqWmqTHuGIF4d5TQDW/5fkTsXz4ir7o
         MlC/YcaEGxCzzT5jlTz+yPIB4iFzAHGYfK9YHaout7eDINyw9HwPS+hMagrWL05pNA+K
         uLqwQmQSXifiNVih0t2xxkeI2EEVTvb82nMUobbfJ/xAY1JBB968Podvp983N9JO903j
         HGSkG47KqtotwQxL8iu6G6aYjuo+j7jb9t898zu31NoNP8Gfx0QPGjQ0oB8g3EBXM+OM
         JyOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798212500; x=1798817300;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=x2fYFBXYYwPeyC+Zq+eJSuYP3HdWGDSG1Ktkp40X48o=;
        b=2GKPZ9WtxiXOjGVc/fsFyxVJ2M/fMRFa9SusocdxuzI6Vc1mZ0VP6OVKMiYdVaZWFK
         5rzeMqp5nEAghvCW/Yt9EKVJuJXVX6b4oliGgxKQo/67QC2vqo5bDJc6KXpNpDKUXeX7
         NRmNj9a+Ha4WBRT1vQVOkdK43G1y8/eEn/y+hpiG+iEYd+d3Lq19SJA3UkDRJy4oBxMa
         NQzYNRr0SGfnyi4w43wZ/94r4N+/lyOJJGfnjKuowa2EiksRhUyRJ2X70jtUKCQEjeIg
         SnAjm67FeJixps7NEDpMQ3L+jdm/hGYh9zqIIyFZ32HX6kTmz58d5bsqwk2RM4Fxsms1
         OxKg==
X-Gm-Message-State: AB4q+uEL8RrMuCKiZJ/DIkzuBfq87hquOeH8njUeWUETEpAyl8GN1Pzz
	8Kx3fCpq1CU0ee7RIy5i6WnICHwGpijbiwCa7IRtlno8kl1vqTeo+dJft9mPog==
X-Gm-Gg: AZFdTZf5KXjhZMlmpFn1sCdpSTK91qiryeFnir44040x7t8yL1MGwuOzPTPulp6ns5t
	tN+/LwCWJyrCO8IHyFEn8cfJH1n8bPFcUKfBHqmzpTZngpWtubknz8j3JYaxEY424zYnwZRparc
	7Lwy+5nOL2lIVyKK77uEjIEmjT3edNVgUYLT2LST2NBJNWO6b1zSdG4EN1evHyy1uA6FX1tJ+XE
	6STb25k58QpRPMrS3qZLc9MtbBnjyysvKqZoZBrUPyD49feHhG49Zcy+O3AYkeujN7mnI6pzTgy
	bdthPBwVgCKlhlk6oP46ciYMhdAGGCwzEBZ710x2/CKeJSF+oA5Y/VEFy4MKdjgRsQVHpTu0cD6
	1mZmC6xHy2rXrSaGEXgk73Mq7Xzvuc0fD3s0P5Qf6/TSRXtdJdqpTZUnG35A6NMZ9Hs+KXIBZJD
	DYIzb0mdTR4WoPkhxiK7+58sIbGkE3krpRDjdRf3jH01Cfvo6hrdh/D5BXI+llXMomSZe7mn+0Z
	a/kYmGg1WMqYPCYYwyCttA2XErokMLZNWUu7fjsXxzWP4T4EB7uY5Hk18oMF3i9z1SAt6nLVq78
	l/3OGF+5fS5VkkC8aHC8um6VT+A5KNXrv+hTgiDPHXARsvJfV2wFev+Jy+E1ww==
X-Received: by 2002:a05:6a21:8b0c:b0:42a:1e28:9980 with SMTP id adf61e73a8af0-430daddce55mr10732786637.13.1798212499958;
        Fri, 25 Dec 2026 07:28:19 -0800 (PST)
Received: from [172.17.0.2] (ec2-3-42-157-193.us-west-2.compute.amazonaws.com. [3.42.157.193])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce44d36f221sm7175434a12.15.2026.12.25.07.28.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 07:28:19 -0800 (PST)
Message-ID: <6b2e8b93.29f0364d.3961fb.439a@mx.google.com>
Date: Fri, 25 Dec 2026 07:28:19 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============8912670058422084059=="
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
Subject: RE: Bluetooth: PA: Periodic advertising sockets
In-Reply-To: <20261225121533.2049115-2-rolandschober1968@gmail.com>
References: <20261225121533.2049115-2-rolandschober1968@gmail.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============8912670058422084059==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1253783/

---Test result---

Test Summary:
CheckPatch                    FAIL      6.93 seconds
VerifyFixes                   PASS      0.05 seconds
VerifySignedoff               PASS      0.06 seconds
GitLint                       PASS      1.15 seconds
SubjectPrefix                 PASS      0.34 seconds
BuildKernel                   PASS      20.31 seconds
CheckAllWarning               PASS      23.24 seconds
CheckSparse                   WARNING   24.68 seconds
BuildKernel32                 PASS      20.47 seconds
CheckKernelLLVM               PASS      22.07 seconds
TestRunnerSetup               PASS      485.18 seconds
TestRunner_l2cap-tester       PASS      14.85 seconds
TestRunner_iso-tester         PASS      11.79 seconds
TestRunner_bnep-tester        PASS      3.12 seconds
TestRunner_mgmt-tester        FAIL      84.61 seconds
TestRunner_rfcomm-tester      PASS      4.39 seconds
TestRunner_sco-tester         PASS      5.41 seconds
TestRunner_ioctl-tester       PASS      4.48 seconds
TestRunner_mesh-tester        PASS      4.41 seconds
TestRunner_smp-tester         PASS      4.28 seconds
TestRunner_userchan-tester    PASS      3.17 seconds
TestRunner_6lowpan-tester     PASS      4.34 seconds
IncrementalBuild              PASS      87.88 seconds

Details
##############################
Test: CheckPatch - FAIL
Desc: Run checkpatch.pl script
Output:
[RFC,v3,1/7] Bluetooth: hci_sync: Disable PA before removing an advertising set
WARNING: Prefer a maximum 75 chars per line (possible unwrapped commit description?)
#154: 
[1] https://patchwork.kernel.org/project/bluetooth/patch/20261127085525.264299-8-rolandschober1968@gmail.com/

WARNING: Non-standard signature: Assisted-by:
#157: 
Assisted-by: Claude:claude-opus-5-5

ERROR: Unrecognized email address: 'Claude:claude-opus-5-5'
#157: 
Assisted-by: Claude:claude-opus-5-5

total: 1 errors, 2 warnings, 0 checks, 125 lines checked

NOTE: For some of the reported defects, checkpatch may be able to
      mechanically convert to the typical style using --fix or --fix-inplace.

/home/runner/work/bluetooth-next/bluetooth-next/src/patch/15126059.patch has style problems, please review.

NOTE: Ignored message types: UNKNOWN_COMMIT_ID

NOTE: If any of the errors are false positives, please report
      them to the maintainer, see CHECKPATCH in MAINTAINERS.


[RFC,v3,2/7] Bluetooth: hci_sync: Repeat a pause with an unknown result
WARNING: Non-standard signature: Assisted-by:
#140: 
Assisted-by: Claude:claude-opus-5-6

ERROR: Unrecognized email address: 'Claude:claude-opus-5-6'
#140: 
Assisted-by: Claude:claude-opus-5-6

total: 1 errors, 1 warnings, 0 checks, 37 lines checked

NOTE: For some of the reported defects, checkpatch may be able to
      mechanically convert to the typical style using --fix or --fix-inplace.

/home/runner/work/bluetooth-next/bluetooth-next/src/patch/15126060.patch has style problems, please review.

NOTE: Ignored message types: UNKNOWN_COMMIT_ID

NOTE: If any of the errors are false positives, please report
      them to the maintainer, see CHECKPATCH in MAINTAINERS.


[RFC,v3,3/7] Bluetooth: hci: Add Periodic Advertising with Responses definitions
WARNING: Non-standard signature: Assisted-by:
#133: 
Assisted-by: Claude:claude-opus-5-5

ERROR: Unrecognized email address: 'Claude:claude-opus-5-5'
#133: 
Assisted-by: Claude:claude-opus-5-5

total: 1 errors, 1 warnings, 85 lines checked

NOTE: For some of the reported defects, checkpatch may be able to
      mechanically convert to the typical style using --fix or --fix-inplace.

/home/runner/work/bluetooth-next/bluetooth-next/src/patch/15126061.patch has style problems, please review.

NOTE: Ignored message types: UNKNOWN_COMMIT_ID

NOTE: If any of the errors are false positives, please report
      them to the maintainer, see CHECKPATCH in MAINTAINERS.


[RFC,v3,4/7] Bluetooth: PA: Add periodic advertising sockets
WARNING: Non-standard signature: Assisted-by:
#206: 
Assisted-by: Claude:claude-opus-5-5

ERROR: Unrecognized email address: 'Claude:claude-opus-5-5'
#206: 
Assisted-by: Claude:claude-opus-5-5

WARNING: added, moved or deleted file(s), does MAINTAINERS need updating?
#310: 
new file mode 100644

total: 1 errors, 2 warnings, 0 checks, 1131 lines checked

NOTE: For some of the reported defects, checkpatch may be able to
      mechanically convert to the typical style using --fix or --fix-inplace.

/home/runner/work/bluetooth-next/bluetooth-next/src/patch/15126062.patch has style problems, please review.

NOTE: Ignored message types: UNKNOWN_COMMIT_ID

NOTE: If any of the errors are false positives, please report
      them to the maintainer, see CHECKPATCH in MAINTAINERS.


[RFC,v3,5/7] Bluetooth: Keep other advertising off the train of a PA socket
WARNING: Non-standard signature: Assisted-by:
#171: 
Assisted-by: Claude:claude-opus-5-5

ERROR: Unrecognized email address: 'Claude:claude-opus-5-5'
#171: 
Assisted-by: Claude:claude-opus-5-5

total: 1 errors, 1 warnings, 0 checks, 239 lines checked

NOTE: For some of the reported defects, checkpatch may be able to
      mechanically convert to the typical style using --fix or --fix-inplace.

/home/runner/work/bluetooth-next/bluetooth-next/src/patch/15126064.patch has style problems, please review.

NOTE: Ignored message types: UNKNOWN_COMMIT_ID

NOTE: If any of the errors are false positives, please report
      them to the maintainer, see CHECKPATCH in MAINTAINERS.


[RFC,v3,6/7] Bluetooth: PA: Set the periodic advertising data with sendmsg()
WARNING: Non-standard signature: Assisted-by:
#139: 
Assisted-by: Claude:claude-opus-5-5

ERROR: Unrecognized email address: 'Claude:claude-opus-5-5'
#139: 
Assisted-by: Claude:claude-opus-5-5

total: 1 errors, 1 warnings, 0 checks, 146 lines checked

NOTE: For some of the reported defects, checkpatch may be able to
      mechanically convert to the typical style using --fix or --fix-inplace.

/home/runner/work/bluetooth-next/bluetooth-next/src/patch/15126063.patch has style problems, please review.

NOTE: Ignored message types: UNKNOWN_COMMIT_ID

NOTE: If any of the errors are false positives, please report
      them to the maintainer, see CHECKPATCH in MAINTAINERS.


[RFC,v3,7/7] Bluetooth: PA: Add Periodic Advertising with Responses
WARNING: Non-standard signature: Assisted-by:
#162: 
Assisted-by: Claude:claude-opus-5-5

ERROR: Unrecognized email address: 'Claude:claude-opus-5-5'
#162: 
Assisted-by: Claude:claude-opus-5-5

total: 1 errors, 1 warnings, 0 checks, 476 lines checked

NOTE: For some of the reported defects, checkpatch may be able to
      mechanically convert to the typical style using --fix or --fix-inplace.

/home/runner/work/bluetooth-next/bluetooth-next/src/patch/15126065.patch has style problems, please review.

NOTE: Ignored message types: UNKNOWN_COMMIT_ID

NOTE: If any of the errors are false positives, please report
      them to the maintainer, see CHECKPATCH in MAINTAINERS.


##############################
Test: CheckSparse - WARNING
Desc: Run sparse tool with linux kernel
Output:
net/bluetooth/hci_event.c: note: in included file (through include/net/bluetooth/hci_core.h):
##############################
Test: TestRunner_mgmt-tester - FAIL
Desc: Run mgmt-tester with test-runner
Output:
Total: 531, Passed: 529 (99.6%), Failed: 2, Not Run: 0

Failed Test Cases
Read Exp Feature - Success                           Failed       0.014 seconds
Read Exp Feature - Success (Index None)              Failed       0.015 seconds


https://github.com/bluez/bluetooth-next/pull/1447

---
Regards,
Linux Bluetooth


--===============8912670058422084059==--
