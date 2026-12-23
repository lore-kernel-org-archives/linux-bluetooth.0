Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798046779;
	b=mhrqEOgqez1DLXwqy3SJMbFekn917sHvOevZt+A1GMJSaAoY/tfdIX0PcLNUwWjn272d
	 9jCO0YzbZ+aKvxQmjHAGXWk/157Pt157muCXSblxUPWqIEB/7rTfxdtiZG2y+v8DKbnOv
	 EkYeGzxxBG2q1efUtOQLvDRTAn+t+Pf/rN1f/zAn8xoySlQ3FX9hi/DEoPvq8ob3VynAc
	 aG+gYdBBAF8Yd0s4nquWdSIcLKghn1wqnMT5VTlRfblxoz/pJuXUcawtCXLUT6SmWc0uo
	 59HEMsSzvQ2vkBrNBVljWjFe5BD4GBlVZ0nhRuDiFfM2npl0ajQCX7J88NXApmw2Z6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798046779;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=Y3B10X+/c1BfWDDW9HVHijNDSAU5gdnCIR2l1EgwKD8=;
	b=bkBqdBf3BICqn4hrAu54cUKXNf4X8GDukfR7BK/v637cBEKyjvO5XVUn2Do8ilX3LJGn
	 7rCdVZHzp8ZXx9kif+eRHPajwxa4+FFBo5fKOw1yjVIW43X3UKHy4OBYwm6aDee8DORpa
	 EJJyxxE1RiPCdbCfnVxEdWScI6VYsqr6crrN/XNRfDJ6bfzgBut344FmYMhsqm/E+bf6C
	 HLxlM6sG1PoPYX02gKrCcwNZexOZ8ItHQeXR2yF9l3CjlmT/Y3RTuTvuNprI4PTj76h60
	 V1lAXHAM9zcf21wmjDJz4raDdbI7ahsaZ+MrzzdvlZYscPNi+aJmm6LGAAZ+d7R/Zow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="i/RFg2v1";
	arc=none smtp.remote-ip=74.125.82.54
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7FDC606A33A
	for <linux-bluetooth@vger.kernel.org>; Wed, 23 Dec 2026 17:26:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7FDC606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i/RFg2v1
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-1b5d5f5a5adso2133661c88.1
        for <linux-bluetooth@vger.kernel.org>; Wed, 23 Dec 2026 09:26:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798046778; x=1798651578; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Y3B10X+/c1BfWDDW9HVHijNDSAU5gdnCIR2l1EgwKD8=;
        b=i/RFg2v1kq8TUlp2ZzQKMeT5o9e+jTLb+XeYQY/vwG30Ws7eBhNl0zcT+enjYXwfxv
         iJ6U6K5y1L8W/Z7d3vcP8D909rz/Zl/vuXvwAw+lNoPyUKTa83BI8SxKwk5C+4i2kbFz
         0PaLQkLAav5lYHKNGjdeJLDN9F8gbnuP0eTWCMb2+3NwNKfdYq+W61tiTylHmx90bApG
         gB7JeBGEcEGf0SfMpC2VFZWfRtHeocdwGWNGe4V2QlvPFkNp89h9CFIY2u8ZssJcEMqA
         7bQTub53kH0/YPw3BNxdD8Zj0aUTN8NcKwyE14VW97so4UopHMqvcAtl0DQX3N3xKBKN
         eYCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798046778; x=1798651578;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Y3B10X+/c1BfWDDW9HVHijNDSAU5gdnCIR2l1EgwKD8=;
        b=O0Ii5As7LQm2HB2fbOYy6mGLlQuqnR/uimyVZwgxFQ4KBO6MlYQmyMyRpkJfuna2aI
         5nNOSgq1bc6hWSy+4JkeExo7okYcCIK+kNytwEfPeicblVPZ+LgFrnkJ5il/tE+xDJSS
         RHtuwmyR3qpnP0FDJL7GQ3Ly/u7XS7UpzfBNZDCwrESgcXMH6ae92W8gvs4Jn++NgZlQ
         X5pAo0Z3uBvZPJIXGAXPG6GZArNa2rVdKeDSAA1HAF65fjERVoYiepXqDdwQqvc7CS3N
         +Wzi7uVRpICKilA5ANIKr+DBxsV66diPrCdenxUQWeAi90Dlly6pfgPW6wGhMM/7BmZJ
         xwow==
X-Gm-Message-State: AB4q+uFqT3XFv5jujExDjcGqYyzE94+0v/aNpuSzXWFaZpVS0mjEZqgI
	2r/p0E5eLFvH5AZfDicW7qiPgEDwYoKN0vo4vW1ZYbo7cscVsutBQMSjA3jl6A==
X-Gm-Gg: AZFdTZcO+nbn+K3+kQIxLtc19mWOqbcsf+UKyCAukbX+UmyzyZwRKFLzKGSGWwBAy16
	KLM+e1GUD1UbTlRqqi/iq/fhTNp7UpguK3Ao0tChifvVQfAD/BWwVssQdRzQQhkCi7v6YhHj+O/
	7XmpKP0prlkUd6nWgcofbCPjIOrropC3eUfJ5ULiZRLUXnR3w/edO6u9QxhglFxGmxxchZYdi+t
	OaXmBkSdBXTKSQV8SPUD9Zp8R9jGiBrVNirdLQnzxFguYhI7AaVJAfhjSCNmiUiPwEWEzkRAiLj
	ql+twGp4FukhKoCI04e9VJ2msBKp/n6RCTv6SOvvabZ1zLuAjM8g4uDRd4zfrFhLXDEFKtNXIYx
	L8zcjHPBbXtMkFg2lAmrFFk5Cq14DGeXCvhbB2sd1WB9AXLMJCB4IwC/+fmN+NbJiwi178Nwc/b
	CMsW+zUKg2/3KwBghBFUNmPOp/TbC5YpUPS94VW9r+ZoKYQu+FrHES28LmAROheKOm9Wx+VkZSM
	Sy6IIsSOedV90ppChKwnRWrK3ne8fur2CMw8wsE9mfNln4NDbEmmCQuUGwDLAqqiUk05zWhfcs9
	khxd2tTRPpSo4Y+vjbiolfQxsN0e
X-Received: by 2002:a05:701b:4192:10b0:1c7:1da0:994c with SMTP id a92af1059eb24-1c9b7bc825emr5941681c88.20.1798046777778;
        Wed, 23 Dec 2026 09:26:17 -0800 (PST)
Received: from [172.17.0.2] ([4.236.94.122])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb451f9sm43133310c88.7.2026.12.23.09.26.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 09:26:17 -0800 (PST)
Message-ID: <6b2c0439.cf098c9d.32c94f.626a@mx.google.com>
Date: Wed, 23 Dec 2026 09:26:17 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============8200609900231357311=="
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
To: linux-bluetooth@vger.kernel.org, lee@kernel.org
Subject: RE: Bluetooth: Fix L2CAP, SMP, and HCI issues (batch 2)
In-Reply-To: <20261223161304.2290575-2-lee@kernel.org>
References: <20261223161304.2290575-2-lee@kernel.org>
Reply-To: linux-bluetooth@vger.kernel.org

--===============8200609900231357311==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1252432/

---Test result---

Test Summary:
CheckPatch                    PASS      8.09 seconds
VerifyFixes                   PASS      0.10 seconds
VerifySignedoff               PASS      0.09 seconds
GitLint                       FAIL      2.09 seconds
SubjectPrefix                 PASS      0.77 seconds
BuildKernel                   PASS      19.99 seconds
CheckAllWarning               PASS      24.25 seconds
CheckSparse                   WARNING   26.78 seconds
BuildKernel32                 PASS      21.10 seconds
CheckKernelLLVM               PASS      21.02 seconds
TestRunnerSetup               PASS      475.59 seconds
TestRunner_l2cap-tester       PASS      15.51 seconds
TestRunner_iso-tester         PASS      10.63 seconds
TestRunner_bnep-tester        PASS      2.79 seconds
TestRunner_mgmt-tester        PASS      82.74 seconds
TestRunner_rfcomm-tester      PASS      4.09 seconds
TestRunner_sco-tester         PASS      4.91 seconds
TestRunner_ioctl-tester       PASS      4.12 seconds
TestRunner_mesh-tester        PASS      4.03 seconds
TestRunner_smp-tester         PASS      3.95 seconds
TestRunner_userchan-tester    PASS      2.84 seconds
TestRunner_6lowpan-tester     PASS      4.01 seconds
IncrementalBuild              PASS      81.54 seconds

Details
##############################
Test: GitLint - FAIL
Desc: Run gitlint
Output:
[v3,8/9] Bluetooth: SMP: Serialise identity_resolving_keys writers with irks_lock

1: T1 Title exceeds max length (81>80): "[v3,8/9] Bluetooth: SMP: Serialise identity_resolving_keys writers with irks_lock"
##############################
Test: CheckSparse - WARNING
Desc: Run sparse tool with linux kernel
Output:
net/bluetooth/hci_event.c: note: in included file (through include/net/bluetooth/hci_core.h):net/bluetooth/hci_event.c: note: in included file (through include/net/bluetooth/hci_core.h):


https://github.com/bluez/bluetooth-next/pull/1436

---
Regards,
Linux Bluetooth


--===============8200609900231357311==--
