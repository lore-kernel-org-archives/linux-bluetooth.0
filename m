Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796350270;
	b=BhaOY+A3Ca/H5iqXhAb4fjj1rVOw4ftSUfHCPvbibUkwaHp6vMm7l6h1GJ4r7h6rAB03
	 J1lr0sRHGBHkKBA8S/gIDGIWg2Qpkxx79W3TnHj/UnRQ+25d9pbmbO1rk++xCPXD1jya9
	 JVIBEhqcNgnpm1tNXRbEr0O+h4YUf0Crb+aMWpUPQEZpxcM2JXTvQi4GD0PKrzx3flSma
	 6+jkOLYzS5f+qDehwqO39UeSXmy6UZ9In/qagntsiGgTVV6vne030ynp/reUhNPuoTH04
	 Wt7fjLnSlMo6iZhHWtEKXjy9U5wgWQ6U0dXHI0HQ+P4NiJp1OHB7+gTOBb7izwQ5rTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796350270;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=V0G9kPz+cP8A8r2IWJRlBE1nWQqqJTjat5/kzutkwTk=;
	b=Styl2CHSK4VjyU99zKdaKy40AHKkqWeG6d1JsUkMj16t6Ki4v8VCzm7xsRhRQMfpDjyS
	 66XGwSlp7VX+xKaUEB1mjxIMYjkSqkqhwVTxW54aVGvtjVDhmEPGy67kAm8K8azxGFake
	 WAp7L7GlXqiFOYAtfeAkYNsiAjCECeOhW+Elc9HKa/vpYOwC89Od5CrxJjD33shQB1rrU
	 ZzNCi0+8MbW/r9Gypkgf6EoyLvcQpoqrYAdQDzgJY2Wv4vZWXbe9c79zregP3uG8e4PNt
	 yCagKosLmW50GYkxPGdXgKh4SZ+SBl3TsZ7WrilQlT9C4v4p3uvaiHJTZaDJoIPfESg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uh5hZg4U;
	arc=none smtp.remote-ip=209.85.216.54
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com [209.85.216.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87C6E606A322
	for <linux-bluetooth@vger.kernel.org>; Fri,  4 Dec 2026 02:11:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87C6E606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uh5hZg4U
Received: by mail-pj1-f54.google.com with SMTP id 98e67ed59e1d1-3b564fe29cfso257845a91.3
        for <linux-bluetooth@vger.kernel.org>; Thu, 03 Dec 2026 18:11:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796350270; x=1796955070; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=V0G9kPz+cP8A8r2IWJRlBE1nWQqqJTjat5/kzutkwTk=;
        b=uh5hZg4ULkr/kFpVRdBDHjE15u5RBLn2SRkT+p66/OldGPhxZaSqHgOsnLa9MJMqvd
         cxNtv//O+rJ69c/vW4r8riiiW7KT9fWr1rwApNtRUoWeyhqg71JmTREXAgmIO+PUvm8W
         nqi+l8tJ/vpxMAtqAFGmX+Y/Md018kpKtehjJPgmmH8tIffYs/VEINN855aSW3GidSCs
         1033PiE8aRHBBL09mDBudP2w9Y7YyLmNOAkj17MYP+LFRkledx6iPYc2ClSf1wQh5Fhr
         V/ybBqfJepyYsLVlBoHD3jFJSgWe8zHbwLrTgPbKVvyLXiIZaJ1BQdDC7gHPSPkE+TZ2
         4hZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796350270; x=1796955070;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=V0G9kPz+cP8A8r2IWJRlBE1nWQqqJTjat5/kzutkwTk=;
        b=CucwGm0NhzSqrkbhRFmkoZIOMMMzCBp8KkLQ0JFon726ZhFHTU2vSrHljl2tiNg24Z
         sUMr1Jjn/II5JWQwBhMcn/7MWw+z3zNzazw1bCyxb7/XU2rf/I7LYZV3pcn5/g2EdoIr
         QjFvQv9TIG7hcoEDGpbYmSV/qKMVRQ5BZG7qR7jy7poeIMTYd7GWSUA+GSzSPFdc/jvC
         RMfGveGRK6bkgaAzenjofNrTilrktAjla7HUdHTIOg82KlQcJWfE6UiMUXFqJIMXPP3Q
         czQLkG+xSt6cTAAYVxK9Lx9ZO0bEW4PAYbADTtkZAwApvgkooW7mMeYiG9yOs2wtTKxE
         GqAA==
X-Gm-Message-State: APuU4Z/0ERFxg8ok7orhFEGlP+CN06SOF45fLxUWP2rQJrmR1c1HZnPA
	ni5zyTSZVU0GQXTv1a1NWlfsSFdwoEUdkypJiTiX8keUE77YG8nAvaaltB3OcQ==
X-Gm-Gg: AZFdTZeFGKv31U/JHCPAFLy8ykqsnF+DwAi2tr13J5muy21HMfpNEbJOhzm3lVWgeDT
	zMJYaev1dTax1+AAHm+1DI+FbqTncbadOSMJozdX1PLgHY1DXlf0sBfHHtewwboODaMvxjdqn9+
	f4/et1sotJoLknKLaZjJkqJP+9UVqPXhDyuPR7wNd0WbSD8R3AtwYaz1E+FRNJ8xRDr7SstIUZh
	3w/zw+l9tLa2cHMQCipck8RjBpj0cEyWceLkvBBhHyi2M0f+Ii+uuJUv+3zVokYQqwW/x1GRwBU
	rMvEIk1ha362QPmuEsvp4vsF9nUppX1l2fy0pp2GyjLaZbIt3gWcfTVYzs5UIzmQOkqIT5YXFDY
	nyPh/AtNpRuLsmDHPyqupclxmFHI89kO8vxN0ld8oRhV2eDR3NVZLwZnm9q3A+eUzfI9nY5ZFFf
	5GeoPjK71gVwmyp1FzpOsi+LUtptyDN+ncYKIIBD5jh/yh8dLiTQdEwQ7oF155VNFPsCxOZcR07
	zXaVcIN7I6/+HsBEF9cmdIjstJeVTbHxDvBELaltrcmcddKjhydgCVWk7Z/o/B7bhyfZCvAgGLw
	s42+NRjUlePyuRfVI7mAlUFhNLAs9Qw10dWRWEJn4OhEbxraNgNlUUPma8c36w==
X-Received: by 2002:a17:90b:4c41:b0:3b4:97f:8fc7 with SMTP id 98e67ed59e1d1-3b5e05d78a4mr390495a91.12.1796350269782;
        Thu, 03 Dec 2026 18:11:09 -0800 (PST)
Received: from [172.17.0.2] (ec2-3-42-157-141.us-west-2.compute.amazonaws.com. [3.42.157.141])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddc56313sm1292258a91.14.2026.12.03.18.11.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 18:11:09 -0800 (PST)
Message-ID: <6b12213d.9781f4b0.1874e7.ac6f@mx.google.com>
Date: Thu, 03 Dec 2026 18:11:09 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============7221792940506970545=="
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
In-Reply-To: <20261203221405.682222-2-rolandschober1968@gmail.com>
References: <20261203221405.682222-2-rolandschober1968@gmail.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============7221792940506970545==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1231163/

---Test result---

Test Summary:
CheckPatch                    FAIL      4.21 seconds
VerifyFixes                   PASS      0.04 seconds
VerifySignedoff               PASS      0.04 seconds
GitLint                       PASS      0.89 seconds
SubjectPrefix                 PASS      0.23 seconds
BuildKernel                   PASS      20.39 seconds
CheckAllWarning               PASS      23.14 seconds
CheckSparse                   WARNING   24.63 seconds
BuildKernel32                 PASS      20.27 seconds
CheckKernelLLVM               PASS      22.12 seconds
TestRunnerSetup               PASS      476.01 seconds
TestRunner_l2cap-tester       PASS      14.16 seconds
TestRunner_iso-tester         PASS      11.53 seconds
TestRunner_bnep-tester        PASS      3.10 seconds
TestRunner_mgmt-tester        PASS      84.57 seconds
TestRunner_rfcomm-tester      PASS      4.37 seconds
TestRunner_sco-tester         PASS      5.36 seconds
TestRunner_ioctl-tester       PASS      4.45 seconds
TestRunner_mesh-tester        PASS      4.38 seconds
TestRunner_smp-tester         PASS      4.25 seconds
TestRunner_userchan-tester    PASS      3.16 seconds
TestRunner_6lowpan-tester     PASS      4.29 seconds
IncrementalBuild              PASS      60.98 seconds

Details
##############################
Test: CheckPatch - FAIL
Desc: Run checkpatch.pl script
Output:
[RFC,v2,1/6] Bluetooth: hci: Add Periodic Advertising with Responses definitions
WARNING: Non-standard signature: Assisted-by:
#132: 
Assisted-by: Claude:claude-fable-5-2

ERROR: Unrecognized email address: 'Claude:claude-fable-5-2'
#132: 
Assisted-by: Claude:claude-fable-5-2

total: 1 errors, 1 warnings, 89 lines checked

NOTE: For some of the reported defects, checkpatch may be able to
      mechanically convert to the typical style using --fix or --fix-inplace.

/home/runner/work/bluetooth-next/bluetooth-next/src/patch/15052296.patch has style problems, please review.

NOTE: Ignored message types: UNKNOWN_COMMIT_ID

NOTE: If any of the errors are false positives, please report
      them to the maintainer, see CHECKPATCH in MAINTAINERS.


[RFC,v2,2/6] Bluetooth: hci_sync: Disable PA before removing an advertising set
WARNING: Prefer a maximum 75 chars per line (possible unwrapped commit description?)
#144: 
[1] https://patchwork.kernel.org/project/bluetooth/patch/20261127085525.264299-8-rolandschober1968@gmail.com/

WARNING: Non-standard signature: Assisted-by:
#147: 
Assisted-by: Claude:claude-fable-5-2

ERROR: Unrecognized email address: 'Claude:claude-fable-5-2'
#147: 
Assisted-by: Claude:claude-fable-5-2

total: 1 errors, 2 warnings, 0 checks, 55 lines checked

NOTE: For some of the reported defects, checkpatch may be able to
      mechanically convert to the typical style using --fix or --fix-inplace.

/home/runner/work/bluetooth-next/bluetooth-next/src/patch/15052297.patch has style problems, please review.

NOTE: Ignored message types: UNKNOWN_COMMIT_ID

NOTE: If any of the errors are false positives, please report
      them to the maintainer, see CHECKPATCH in MAINTAINERS.


[RFC,v2,3/6] Bluetooth: hci_event: Stop PA when an advertising set times out
WARNING: Non-standard signature: Assisted-by:
#134: 
Assisted-by: Claude:claude-fable-5-2

ERROR: Unrecognized email address: 'Claude:claude-fable-5-2'
#134: 
Assisted-by: Claude:claude-fable-5-2

total: 1 errors, 1 warnings, 0 checks, 38 lines checked

NOTE: For some of the reported defects, checkpatch may be able to
      mechanically convert to the typical style using --fix or --fix-inplace.

/home/runner/work/bluetooth-next/bluetooth-next/src/patch/15052298.patch has style problems, please review.

NOTE: Ignored message types: UNKNOWN_COMMIT_ID

NOTE: If any of the errors are false positives, please report
      them to the maintainer, see CHECKPATCH in MAINTAINERS.


[RFC,v2,4/6] Bluetooth: MGMT: Add Add Periodic Advertising Parameters command
WARNING: Non-standard signature: Assisted-by:
#139: 
Assisted-by: Claude:claude-fable-5-2

ERROR: Unrecognized email address: 'Claude:claude-fable-5-2'
#139: 
Assisted-by: Claude:claude-fable-5-2

total: 1 errors, 1 warnings, 0 checks, 270 lines checked

NOTE: For some of the reported defects, checkpatch may be able to
      mechanically convert to the typical style using --fix or --fix-inplace.

/home/runner/work/bluetooth-next/bluetooth-next/src/patch/15052299.patch has style problems, please review.

NOTE: Ignored message types: UNKNOWN_COMMIT_ID

NOTE: If any of the errors are false positives, please report
      them to the maintainer, see CHECKPATCH in MAINTAINERS.


[RFC,v2,5/6] Bluetooth: MGMT: Add Add Periodic Advertising Data command
WARNING: Non-standard signature: Assisted-by:
#128: 
Assisted-by: Claude:claude-fable-5-2

ERROR: Unrecognized email address: 'Claude:claude-fable-5-2'
#128: 
Assisted-by: Claude:claude-fable-5-2

total: 1 errors, 1 warnings, 0 checks, 140 lines checked

NOTE: For some of the reported defects, checkpatch may be able to
      mechanically convert to the typical style using --fix or --fix-inplace.

/home/runner/work/bluetooth-next/bluetooth-next/src/patch/15052300.patch has style problems, please review.

NOTE: Ignored message types: UNKNOWN_COMMIT_ID

NOTE: If any of the errors are false positives, please report
      them to the maintainer, see CHECKPATCH in MAINTAINERS.


[RFC,v2,6/6] Bluetooth: MGMT: Add PAwR subevent data and response reports
WARNING: Non-standard signature: Assisted-by:
#138: 
Assisted-by: Claude:claude-fable-5-2

ERROR: Unrecognized email address: 'Claude:claude-fable-5-2'
#138: 
Assisted-by: Claude:claude-fable-5-2

total: 1 errors, 1 warnings, 0 checks, 387 lines checked

NOTE: For some of the reported defects, checkpatch may be able to
      mechanically convert to the typical style using --fix or --fix-inplace.

/home/runner/work/bluetooth-next/bluetooth-next/src/patch/15052301.patch has style problems, please review.

NOTE: Ignored message types: UNKNOWN_COMMIT_ID

NOTE: If any of the errors are false positives, please report
      them to the maintainer, see CHECKPATCH in MAINTAINERS.


##############################
Test: CheckSparse - WARNING
Desc: Run sparse tool with linux kernel
Output:
net/bluetooth/hci_event.c: note: in included file (through include/net/bluetooth/hci_core.h):net/bluetooth/hci_event.c: note: in included file (through include/net/bluetooth/hci_core.h):


https://github.com/bluez/bluetooth-next/pull/1285

---
Regards,
Linux Bluetooth


--===============7221792940506970545==--
