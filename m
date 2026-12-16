Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797462578;
	b=hnnlngy47SSyPJrt221I5BOA1VzruQF1Z3q4MKX0eVJeWjIfTCuCjZb2zz1JaqemVWdQ
	 Uy/jjyO7AbC5BGqsdOMOJEEWoDz3Ch3HdDN3opJ/eJLAqtDfaOQ2cXwvF9n2F7w2PXTRG
	 m7G792kF/1qo9boNw50bMfX1mHpyw4mCzqmb2JX0sacqKBn9w/kFw5uQaBdjxPaoRjaco
	 0f2F23Lz/xJEPltXbbNoU75RZUpA8vHHAgw1Ik4OPjl4oHeKu51tWCHimSQHEIDiVw4P7
	 PUw0V4imJLIIcQd/GAUnFlQoAUdLZOCGgepCkXg9+FCDJCeTQdvD2vy6969bIzIOtQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797462578;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=LzCJMes7eyK6PaV7J8gNzbUabaR2zMecSaRL+3Owfz0=;
	b=1BNE7w8AvWJFCKsbCFtd2rOk9nQRfXMoo27RXR5TIcw6S0+y+3NiFn1xlGY1iVwYB12g
	 YYnd+JnEcCr4w7GLn8XSWstzJdXaK68Kus1diCj1QMxRfPbZoec9HQ5+pGaZlJEmHFEYI
	 Y3qM+Ld71V9eh8SusgLU1WmwF3Jph82sy0L4oCLVe6sYFPJFgcyP9HzyRcrOvYP4X0kWp
	 h+SdVh2XA5oLVAfbrbKro7ma8JZeEVTmVyyBmGIkRthYOOWkS4PTMDjB6BajcfiqNTZhF
	 yL19HxT1FG4Y5Jk94yXIpiYhYy3eWe6y0kngc2Q2E/WQDBal1+gXzFQZb4LrYonXEZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IDjYdP+9;
	arc=none smtp.remote-ip=209.85.167.171
Received: from mail-oi1-f171.google.com (mail-oi1-f171.google.com [209.85.167.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 403D4606A31D
	for <linux-bluetooth@vger.kernel.org>; Wed, 16 Dec 2026 23:09:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 403D4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IDjYdP+9
Received: by mail-oi1-f171.google.com with SMTP id 5614622812f47-4af173320f9so113512b6e.2
        for <linux-bluetooth@vger.kernel.org>; Wed, 16 Dec 2026 15:09:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797462577; x=1798067377; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=LzCJMes7eyK6PaV7J8gNzbUabaR2zMecSaRL+3Owfz0=;
        b=IDjYdP+9DbfOiGTeTl8vFUyFZzklG0i+1pYvs6Q/e/CAI2DHHM0vwO+uedMhzDQlNY
         8dcwxhDuG+T+2zjKtqFVKOI2FpKrR0nhHZlFN88Hp/lfx/AmNWb+d6bfNgpoLXmVdT4R
         HwH5iNkR1uDmc0VBTVGFz3rzQerX9vuYQvOV7rInttmjHiqUvH0/rw0dN/6V27Xx9VxH
         oumGfwzSlrx0MBncQkucvputTLal+rfQO1lwPZJvf5PCcq/TH594ATmJcPutJS4/CGk6
         xPM6Prmso82dJn17YTLM9/TANHZPaU2h3j8sXCDQC4dkk37LM3UGl7tlbB36pl4ooXQC
         kfBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797462577; x=1798067377;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=LzCJMes7eyK6PaV7J8gNzbUabaR2zMecSaRL+3Owfz0=;
        b=HtwFdSjLsv1O7Cf53xK2MkPyzdC5bxVm5LcI4cIKdpzlCIhDnKneab+f4xhJiy6+zR
         T9rS/FeP0lAMImxRPThJT3UJIr+exRW324zD+uhIerVqxQSQbulpoW8pzpWDWvFF9YNe
         LLV0FvW4EDoV4YMWVsMhcYYeyqShYafbYHvaGL83DQMFid9gCcJFlZdao5JGq8UPAGYl
         izPeCoM9BQ4s7l/uUcE42xIQvQ3FP19Zfm7hk1f/6/H8X6np9d3UD27W6Hbl6Wajyleb
         BbLsjqS3WKxbqPAc3s8y5HTggp63QQ8+XCnDqXatLH6VEcQDOyFfW8M5ozA+d5hPCYKl
         ejkQ==
X-Gm-Message-State: AB4q+uGklj+TiaJ/5ovxNVTEdgyA+CA//LLN9VAHLhsq9jIB3ibmBcSM
	UE6VMIXoGg/LThGcP2Z6v+LsEfy9V1HRHsS6bxEPeL18vXU7rV4/NVa3eGfHG4UA
X-Gm-Gg: AZFdTZeNRh+bFtBH96727QKnjYm6lYEVq7nxJ7/+g4heXrZt0agp4bsvaUrqTiQkgmo
	b/X1UgiV8SNPQ2ZEcVVmbU0lJN6gsY1V9Mx3jofgFeb7yH7i6AYygx44luK31NO1ZhSLLqRSO30
	CndYiH2TIEUvc2Co+qqz81i+YkD9WXVAChS+zUPg4y3L9YXcGk/29/ZEC750fUJRz3ylBIUlYLK
	ENeMDicyacvOUuJQgjrHZS39L1G+1ZpoTB9AWf/OhHcztafRSbKaYMBegDq1LZUcYxleV3JZuh5
	UG0uk7+b9bUgYhTnisJx5te6ONC1aiqCPXdfTiTbk0cbWhU6Eja6GFww3p44lQFiTJS/JEX41mi
	adI4PLxiSdCfeqBc8G1f/JU1ki7Hs0doQPMmVpAYM+4ua55X166bsXSl5PHS5pV0rr5MwKEG+tx
	hpO6gjBm7PsWhikykOeqbLhIq4WJVhOFvAUtVfHJ4Uf6CRo4blhbcMoee887oSkkqRtXGdYOx20
	aJbzAtXF2F8YwRk083uiX9i4woPfguEdNH3NS26Ma2/KRiJSEbv2I2X8ds8AjpHXTSKYwQ=
X-Received: by 2002:a05:6808:1304:b0:4f4:3790:65fd with SMTP id 5614622812f47-582425e393emr3135553b6e.29.1797462577221;
        Wed, 16 Dec 2026 15:09:37 -0800 (PST)
Received: from [172.17.0.2] ([128.203.199.85])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-5824b0dedbdsm2175777b6e.13.2026.12.16.15.09.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 15:09:36 -0800 (PST)
Message-ID: <6b231a30.a7e90d4b.696d4.b23f@mx.google.com>
Date: Wed, 16 Dec 2026 15:09:36 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============6701613611306734660=="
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
To: linux-bluetooth@vger.kernel.org, dfrancio@gmail.com
Subject: RE: Bluetooth: Disable LL Privacy on Intel JfP (8087:0aaa)
In-Reply-To: <20261216214420.339615-2-dfrancio@gmail.com>
References: <20261216214420.339615-2-dfrancio@gmail.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============6701613611306734660==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1245994/

---Test result---

Test Summary:
CheckPatch                    PASS      1.30 seconds
VerifyFixes                   PASS      0.09 seconds
VerifySignedoff               PASS      0.09 seconds
GitLint                       PASS      0.48 seconds
SubjectPrefix                 PASS      0.18 seconds
BuildKernel                   PASS      18.69 seconds
CheckAllWarning               PASS      21.83 seconds
CheckSparse                   PASS      23.53 seconds
BuildKernel32                 PASS      18.71 seconds
CheckKernelLLVM               PASS      19.29 seconds
TestRunnerSetup               PASS      429.57 seconds
TestRunner_l2cap-tester       PASS      15.10 seconds
TestRunner_iso-tester         PASS      10.52 seconds
TestRunner_bnep-tester        PASS      2.73 seconds
TestRunner_mgmt-tester        PASS      82.58 seconds
TestRunner_rfcomm-tester      FAIL      4.03 seconds
TestRunner_sco-tester         PASS      4.97 seconds
TestRunner_ioctl-tester       PASS      4.05 seconds
TestRunner_mesh-tester        PASS      4.01 seconds
TestRunner_smp-tester         PASS      3.94 seconds
TestRunner_userchan-tester    PASS      2.98 seconds
TestRunner_6lowpan-tester     PASS      4.05 seconds
IncrementalBuild              PASS      21.91 seconds

Details
##############################
Test: TestRunner_rfcomm-tester - FAIL
Desc: Run rfcomm-tester with test-runner
Output:
WARNING: possible circular locking dependency detected
7.3.0-gc551fa811bf3 #1 Not tainted
------------------------------------------------------
kworker/u5:2/69 is trying to acquire lock:
ffffffff8f901ff8 (rfcomm_mutex){+.+.}-{4:4}, at: rfcomm_security_cfm+0x4d/0x390

but task is already holding lock:
ffffffff8f8dc018 (hci_cb_list_lock){+.+.}-{4:4}, at: hci_encrypt_cfm+0xce/0x680

which lock already depends on the new lock.


the existing dependency chain (in reverse order) is:

-> #2 (hci_cb_list_lock){+.+.}-{4:4}:
       __mutex_lock+0x19a/0x2480
       hci_remote_ext_features_evt+0x5c1/0xc80
       hci_event_packet+0x82a/0xc40
       hci_rx_work+0x827/0xdd0
       process_one_work+0x8c3/0x1600
       worker_thread+0x619/0x1010
       kthread+0x3a6/0x530
       ret_from_fork+0x490/0x940
       ret_from_fork_asm+0x19/0x30

-> #1 (&hdev->lock){+.+.}-{4:4}:
       __mutex_lock+0x19a/0x2480
       hci_release_dev+0x15c/0x1190
       device_release+0xca/0x250
       kobject_put+0x151/0x2f0
       device_release+0xca/0x250
       kobject_put+0x151/0x2f0
       l2cap_chan_put+0x215/0x2a0
       l2cap_sock_release+0x1e1/0x230
       sock_release+0x60/0x160
       rfcomm_session_del.isra.0+0x141/0x1d0
       rfcomm_run+0x6e1/0x4c70
       kthread+0x3a6/0x530
       ret_from_fork+0x490/0x940
       ret_from_fork_asm+0x19/0x30
...
Total: 13, Passed: 13 (100.0%), Failed: 0, Not Run: 0


https://github.com/bluez/bluetooth-next/pull/1397

---
Regards,
Linux Bluetooth


--===============6701613611306734660==--
