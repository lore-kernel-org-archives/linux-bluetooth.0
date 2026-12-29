Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798587704;
	b=slRMSaPk4SBRhkAXP/0vQZ+9XmgauOR2a/9P32symFJ7w5LgEOONQX0iX+K6OBEVJ8aO
	 Zk4RijwmF9PM+f8gUrb4epcrbwOHOa7f0/qdPIVDpKy4wih1IYZHBzyw4zezMGRgz3owM
	 mDbSLYley8xyFF65BXmR2wxlR+5+olDPS74h9PRES0jtp2USDGYY94VHV73mr3GoWlLr7
	 ty0C0R99kIZw3WSjdbk7HxJWXJ92C/ut4rpZK8SREKFJiMKtDfdFNyFqzJfeyjSwfISBr
	 bQn5DECp50wGWqjy4kxilbc72kwnGR6XwQc+M/GHutKtDR3/Jez3Qv82aK2JlkvgJIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798587704;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=ziaGXTZwRCUrF749djeuKWo8N4s3/1wvGalmuwMR0OI=;
	b=TTp7sCl43zv8SV4/2FjdLtj9UcK7SpxZhohtRgSn7phipWybZQbYN14N+VQI8n9F19+V
	 myyCpTsDBuC7WQ+ZHXa7it4/OTNeTtY8PKb+NLMtmKMapl3MG2EYZjrIDwIL1FyQnJOkv
	 p52NBPCotKyJKDgtcbd4wHIPcBn+M/BAe/ppAjET0k8fEBGTKNvu5Q6oaFMEuSAIIYaIQ
	 sUUsr1rQukXuljSVcLp359on2XvOfrurqPMszb+k4InktDx8tEnMXSdjf/Y31wEV8eC00
	 itn+OgC5VOCvhdYL+UPq0GkBOmTW58oT7fVb0AzgI+IJEDQEaPAM3H+akGIscgg8/Fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y63imIeK;
	arc=none smtp.remote-ip=209.85.215.177
Received: from mail-pg1-f177.google.com (mail-pg1-f177.google.com [209.85.215.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B4F8606A31F
	for <linux-bluetooth@vger.kernel.org>; Tue, 29 Dec 2026 23:41:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B4F8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y63imIeK
Received: by mail-pg1-f177.google.com with SMTP id 41be03b00d2f7-ccca948203aso2255935a12.3
        for <linux-bluetooth@vger.kernel.org>; Tue, 29 Dec 2026 15:41:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798587703; x=1799192503; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ziaGXTZwRCUrF749djeuKWo8N4s3/1wvGalmuwMR0OI=;
        b=y63imIeKt2f0arDod/QIH42IJT1crIz9IOlwm54P7CQKDWduY5JhltTIZL+yUJFbuo
         aTvwxEqxa4mTvdsvrA+1ktH8YTogfsH2pk9tTqINMq1ns5c7lOKdOXSG0MGjy11OM2WO
         rTeS/lkh/fQozN+RM1iA1rgOpZWlppYcjx6YE0S/wbOrWt0kUr36ovHkzlGRtM2Bw5CM
         eTW1MqD5hjLX0PDbVc6kcEDd4coLkQAmiG36RIoSymKS8GoG3fWjwJdsV+gI5RItc49y
         4ykFwC2tQMumuM1S+Q/+o2FXvbQdZar2H9s+RFgbvXyKlyi9GLgjZIKCoaIwAYrOqir+
         lF3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798587703; x=1799192503;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ziaGXTZwRCUrF749djeuKWo8N4s3/1wvGalmuwMR0OI=;
        b=tqYSokGUk/kGWJshHD0B68cuVQFxv+N6iJMMnvNy1ZZ/g5gkQwsI0iD2reSlj6Ia1K
         M1Ztb4uZwATIy+gGfL+akGNFnDy+eLcJuIbt8fU/zN7P9nonNYB67GC1hNLb2wgNTYl6
         1ynn4MsXcfuJbv1H7U7Mt1QyaQ5X7SLWTRU5qxhjTwGIY6J1dNW7wX4rm4RQAo+ZSWCJ
         CaN8iFX4ckQqwOil3SFO0zr81dECvxWOZXvBgL+06NjRKfkioh8d6i2ymsjGOz/Z/c8S
         8Q/B3MsPaEZ3i4dvcXXq5NwRcfHcptTyqnyYM27v4J0SWvQIrJseEtz0NHmp2dMhJvJt
         7IeA==
X-Gm-Message-State: AB4q+uF2fzYCpWgog59ey31v185SJkgzHspIGlmnb/HK7XBnUxN3PQUl
	QDWSphMh1t6nSSfQiqbh3c3mvHHViQfgdVP62B0jXiNlHgCr0o8xpC5AaWA9bw==
X-Gm-Gg: AZFdTZerZ2A7oA7XfPCliXRnwHVuYAHjdqvacFHUSVYAJogBllLR/dkJz25S3LoVoRZ
	3+I1d8VcU60s7P9GvhUUOfEZiveeQkN1ccXGVyu2LER8S3a+AMruGAfHkW8XN01SQX6DnFyBu2k
	e8OQ3Y3qakzyumUbebwPmjcbh4KpavGGDsl1o5r8ZBXcifbh1f17gUHcYLBMk59ly68BifaTUaC
	js3CQK3SzwGGUySYEINtCSjAe8p7ABSdZ6Zp1v9D0ypK4occodjm6jf+LUv02nxfqGxHzEAj8ij
	pQRjTkZbr8pBsN1EUj0oL32WqSziPcfgVjfLkY87rgkaHvc57/ZrsFgM9mHG7FmYisWzVKMX03I
	87xuq768S4jB2hX00EbRhUJ42aHP04iFXAUi7Rfn9Jd2YwlL4CA3YgvN+eDM9QYMt/MQzOSwruD
	s44d4VPgfkYz0yO4UR9X+RGmi0KSJELoFPntOyWI1OLonFU0aMiPEKv7WxCjp6PwvgaLd9V2AtN
	7YSeXWdQ2A2jxguj/pGwXQnyxZYJhKvShtmG9ikEe+FYeRtcS5MnMaFlx+SfLJsjyXy9sAXwNw6
	zFCDgd+Vl+Jb3vcA1ZpkoB2p6IhNqjOth+Typy/VZTOr8v6M430kGBdU1eQocw==
X-Received: by 2002:a05:6300:218d:b0:424:5f63:c636 with SMTP id adf61e73a8af0-430dd41b233mr21616278637.48.1798587703205;
        Tue, 29 Dec 2026 15:41:43 -0800 (PST)
Received: from [172.17.0.2] (ec2-3-42-157-109.us-west-2.compute.amazonaws.com. [3.42.157.109])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d143acbsm22195606a12.11.2026.12.29.15.41.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 15:41:42 -0800 (PST)
Message-ID: <6b344536.0ed7b611.29bfc1.1981@mx.google.com>
Date: Tue, 29 Dec 2026 15:41:42 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============5413650978770490896=="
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
In-Reply-To: <20261229205753.1380167-2-rolandschober1968@gmail.com>
References: <20261229205753.1380167-2-rolandschober1968@gmail.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============5413650978770490896==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1256480/

---Test result---

Test Summary:
CheckPatch                    FAIL      7.08 seconds
VerifyFixes                   PASS      0.05 seconds
VerifySignedoff               PASS      0.05 seconds
GitLint                       PASS      1.00 seconds
SubjectPrefix                 PASS      0.29 seconds
BuildKernel                   PASS      21.18 seconds
CheckAllWarning               PASS      24.01 seconds
CheckSparse                   WARNING   25.81 seconds
BuildKernel32                 PASS      21.34 seconds
CheckKernelLLVM               PASS      23.35 seconds
TestRunnerSetup               PASS      502.75 seconds
TestRunner_l2cap-tester       PASS      15.05 seconds
TestRunner_iso-tester         PASS      11.96 seconds
TestRunner_bnep-tester        PASS      3.15 seconds
TestRunner_mgmt-tester        FAIL      85.12 seconds
TestRunner_rfcomm-tester      PASS      4.42 seconds
TestRunner_sco-tester         PASS      5.42 seconds
TestRunner_ioctl-tester       PASS      4.51 seconds
TestRunner_mesh-tester        PASS      4.42 seconds
TestRunner_smp-tester         PASS      4.43 seconds
TestRunner_userchan-tester    PASS      3.19 seconds
TestRunner_6lowpan-tester     PASS      4.39 seconds
IncrementalBuild              PASS      77.80 seconds

Details
##############################
Test: CheckPatch - FAIL
Desc: Run checkpatch.pl script
Output:
[RFC,v8,1/6] Bluetooth: hci: Add Periodic Advertising with Responses definitions
WARNING: Non-standard signature: Assisted-by:
#133: 
Assisted-by: Claude:claude-opus-5-5

ERROR: Unrecognized email address: 'Claude:claude-opus-5-5'
#133: 
Assisted-by: Claude:claude-opus-5-5

total: 1 errors, 1 warnings, 85 lines checked

NOTE: For some of the reported defects, checkpatch may be able to
      mechanically convert to the typical style using --fix or --fix-inplace.

/home/runner/work/bluetooth-next/bluetooth-next/src/patch/15134578.patch has style problems, please review.

NOTE: Ignored message types: UNKNOWN_COMMIT_ID

NOTE: If any of the errors are false positives, please report
      them to the maintainer, see CHECKPATCH in MAINTAINERS.


[RFC,v8,2/6] Bluetooth: PA: Add periodic advertising sockets
WARNING: Non-standard signature: Assisted-by:
#200: 
Assisted-by: Claude:claude-opus-5-5

ERROR: Unrecognized email address: 'Claude:claude-opus-5-5'
#200: 
Assisted-by: Claude:claude-opus-5-5

WARNING: added, moved or deleted file(s), does MAINTAINERS need updating?
#341: 
new file mode 100644

total: 1 errors, 2 warnings, 0 checks, 1363 lines checked

NOTE: For some of the reported defects, checkpatch may be able to
      mechanically convert to the typical style using --fix or --fix-inplace.

/home/runner/work/bluetooth-next/bluetooth-next/src/patch/15134581.patch has style problems, please review.

NOTE: Ignored message types: UNKNOWN_COMMIT_ID

NOTE: If any of the errors are false positives, please report
      them to the maintainer, see CHECKPATCH in MAINTAINERS.


[RFC,v8,3/6] Bluetooth: Keep other advertising off the train of a PA socket
WARNING: Non-standard signature: Assisted-by:
#158: 
Assisted-by: Claude:claude-opus-5-5

ERROR: Unrecognized email address: 'Claude:claude-opus-5-5'
#158: 
Assisted-by: Claude:claude-opus-5-5

total: 1 errors, 1 warnings, 0 checks, 359 lines checked

NOTE: For some of the reported defects, checkpatch may be able to
      mechanically convert to the typical style using --fix or --fix-inplace.

/home/runner/work/bluetooth-next/bluetooth-next/src/patch/15134579.patch has style problems, please review.

NOTE: Ignored message types: UNKNOWN_COMMIT_ID

NOTE: If any of the errors are false positives, please report
      them to the maintainer, see CHECKPATCH in MAINTAINERS.


[RFC,v8,4/6] Bluetooth: PA: Set the periodic advertising data with sendmsg()
WARNING: Non-standard signature: Assisted-by:
#141: 
Assisted-by: Claude:claude-opus-5-5

ERROR: Unrecognized email address: 'Claude:claude-opus-5-5'
#141: 
Assisted-by: Claude:claude-opus-5-5

total: 1 errors, 1 warnings, 0 checks, 178 lines checked

NOTE: For some of the reported defects, checkpatch may be able to
      mechanically convert to the typical style using --fix or --fix-inplace.

/home/runner/work/bluetooth-next/bluetooth-next/src/patch/15134580.patch has style problems, please review.

NOTE: Ignored message types: UNKNOWN_COMMIT_ID

NOTE: If any of the errors are false positives, please report
      them to the maintainer, see CHECKPATCH in MAINTAINERS.


[RFC,v8,5/6] Bluetooth: PA: Add Periodic Advertising with Responses
WARNING: Non-standard signature: Assisted-by:
#175: 
Assisted-by: Claude:claude-opus-5-5

ERROR: Unrecognized email address: 'Claude:claude-opus-5-5'
#175: 
Assisted-by: Claude:claude-opus-5-5

total: 1 errors, 1 warnings, 0 checks, 507 lines checked

NOTE: For some of the reported defects, checkpatch may be able to
      mechanically convert to the typical style using --fix or --fix-inplace.

/home/runner/work/bluetooth-next/bluetooth-next/src/patch/15134582.patch has style problems, please review.

NOTE: Ignored message types: UNKNOWN_COMMIT_ID

NOTE: If any of the errors are false positives, please report
      them to the maintainer, see CHECKPATCH in MAINTAINERS.


[RFC,v8,6/6] Bluetooth: MGMT: Add the PA socket experimental feature
WARNING: Non-standard signature: Assisted-by:
#128: 
Assisted-by: Claude:claude-fable-5-2

ERROR: Unrecognized email address: 'Claude:claude-fable-5-2'
#128: 
Assisted-by: Claude:claude-fable-5-2

total: 1 errors, 1 warnings, 0 checks, 103 lines checked

NOTE: For some of the reported defects, checkpatch may be able to
      mechanically convert to the typical style using --fix or --fix-inplace.

/home/runner/work/bluetooth-next/bluetooth-next/src/patch/15134583.patch has style problems, please review.

NOTE: Ignored message types: UNKNOWN_COMMIT_ID

NOTE: If any of the errors are false positives, please report
      them to the maintainer, see CHECKPATCH in MAINTAINERS.


##############################
Test: CheckSparse - WARNING
Desc: Run sparse tool with linux kernel
Output:
net/bluetooth/hci_event.c: note: in included file (through include/net/bluetooth/hci_core.h):net/bluetooth/hci_event.c: note: in included file (through include/net/bluetooth/hci_core.h):net/bluetooth/hci_event.c: note: in included file (through include/net/bluetooth/hci_core.h):
##############################
Test: TestRunner_mgmt-tester - FAIL
Desc: Run mgmt-tester with test-runner
Output:
Total: 531, Passed: 529 (99.6%), Failed: 2, Not Run: 0

Failed Test Cases
Read Exp Feature - Success                           Failed       0.015 seconds
Read Exp Feature - Success (Index None)              Failed       0.016 seconds


https://github.com/bluez/bluetooth-next/pull/1473

---
Regards,
Linux Bluetooth


--===============5413650978770490896==--
