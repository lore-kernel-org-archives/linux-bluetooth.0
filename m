Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797104476;
	b=tQcORfJ7dDjuMjUsWC0hw0BhDb2+y6YQi9ZgJt7izMAzHSm71qgYOq45xv1T+41xDJmK
	 pl5UIvsHw2yAgNqaZdm1/9Ki0agPXfiHcW0Bp67Mp5o2yASxuBx8epuAaKMfGuY6jsEAk
	 oJAMVV7/9a1igQ9m4AnROp1i5W5FYfU/5yNeAoihRg9mf4m55jdBNfEs9Uxu7ZtU0r5rn
	 0Q0Q4KTNkMT4S9Qd+W3XZhiNMN3HUM5737wHwfrLn68HoI0tCIjQiXEqaGL1QpvQul+KX
	 pclgOQPRbaWroQ79B5DbMBqYU84L47pjGtmEOoYToB35JLxL7EtpD3ylUm+ioCr/qoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797104476;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=Y2ewGDDV4g+ro50oomTQOCwPdiDLeU/jheuhDE6pisA=;
	b=IFvBhqzMfR7XpEksh3rJbUNpjetot+INO5+OMPMABbWtdykzcm1JqM2zXDx9WVaMdX8i
	 kpO1W4STYWmOtL9Z3FQ6YHlj9FGoG+zGB6nFya+R6WbHWV9+Oo4luQFI45EckjQnvTBI9
	 wNnFFzjfYgfIFZUd/UaCGEmy+2o5YPixXizZxuP9FABsaz2epiOxOwldhClWcUMKFBBjP
	 rOJ2ZwTXxYqf29J13BonMI8SM1jFX4b6IYhqTceW2V9+Wb/6Mk5NfSRC3dcQlkIQL9GQA
	 e4hzTbEE6nLLKmAPGmc/fKgsAWm/xzzded2XiM0KZXLysPHmsFiobjrCqQayI0qA0tA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x6+W3lmF;
	arc=none smtp.remote-ip=209.85.222.179
Received: from mail-qk1-f179.google.com (mail-qk1-f179.google.com [209.85.222.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D535D606A32D
	for <linux-bluetooth@vger.kernel.org>; Sat, 12 Dec 2026 19:41:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D535D606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x6+W3lmF
Received: by mail-qk1-f179.google.com with SMTP id af79cd13be357-9496317b730so261794085a.1
        for <linux-bluetooth@vger.kernel.org>; Sat, 12 Dec 2026 11:41:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797104475; x=1797709275; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Y2ewGDDV4g+ro50oomTQOCwPdiDLeU/jheuhDE6pisA=;
        b=x6+W3lmFlNXtLoUH7ejhRHO1z2VoJApDwy+iR3Dsd/jVQaUXUAtSb0EhYXVTlt69cq
         FRHve/DzvqUhjzkjCdHahgdcofmwd62QuWbyw5xFLqzn+c3H7YnL2P0PcQVnV/3wtuLf
         qW9KJzN7UpZpDwvnBNrQtdI+UrHgZos8Pr5ao/P02kObag1FRUSR20p4QVhOef1fSlCn
         hwvacNl7+NS40SjDHStFwGo4nhZsPSPgZY0EiFpwDxN2FtB206JrTHQ3sju7HJOkGoqd
         NsrQwseArCqzR1BPWieyq9K2V8ff6oOtwM9sJHjVzdvWSW56qhsQPRKKcNl7hYJC+8s4
         HR+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797104475; x=1797709275;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Y2ewGDDV4g+ro50oomTQOCwPdiDLeU/jheuhDE6pisA=;
        b=f4mzoVatgSGKD27ddZA69kqWq+DkGHV0Dt+FsJ7R9U4XlZnb1H9sAuagB9q3wSYc3c
         ed9lF1K1p85lQtAtxTu+J9xQlQSejuVGze6cryZiKgHpXsFfG5G8EL2eSTlOvDfLVlFC
         OMgwc222qpCy5kDossY4fqIsH9T9U0qkbvDqh4RaVE6AZvbTsKHhMjCDSWWQJs0u3QmB
         R9WTVo1qB6uXlq56JeqMxAj/qgLqbkXecY6Yki4MramFHYp7emr1Fb/Is68G/QqVLBAR
         6mrCslhof6tRDyWWiR6XiHhagagO2NG6M2bFN/4RV8e0Wuty/4A/NJu8C62+qXjUHDRa
         oYsA==
X-Gm-Message-State: APuU4Z9eRLxIcUuwjX6emjziyB+Q5XmTJQ8b/DckoCsQT9y8p40yLHvB
	Rgs//+RqNmHhDnsM/RtUYmRG6X8Q9Cb4yExYfEZ9ANX7TkJurFiCVbCQix56XQ==
X-Gm-Gg: AZFdTZeA+PR+Ewl7w3wrlsC1qd7e6NJ831lxlln9C7aNQmMMDxLmL4fR6sU+OK8SUP6
	273mRxMtNr8sRARC8XswJ2rPfosxo19yP63nwcjlkaUE7piyk1om6mePv74S2MrN3jePO8psBcY
	t6UK1V2BcEbXn7f+v6CQzMZucFZ79dm4HRjpiBV0BytEhCC2jjLVbyqRsykr0GhixT5m2OUD68u
	fQBUMpFytUCSHQUkyLzW7ORw1A4ONH/h7Sb5eg1qCSVxzG0A6fOt0DFEgPdJMCxSjdJTpXGKCU5
	wx4TJHey1K7mvr1tVRJUXaKqHvPLbqyOmLL8PV7snT/s2vUT25uMP1b8EtblIROhiA1FSYEUqYc
	Q5ph86q015nKXTbSGhrK7j9aLO4Ssc1vAQ3Xh5QF+ob45XbLFLudX3dOWhqSYH9wNKbarFZFqxm
	VDjF6A2dK4s42tf/JdAbfPsPTmPd2hc+5SRFoEWrqxsAn3aBVblR97S1YHlD6DETustB4RXDGdl
	zpPhLTiOB0af9K5ijLtrZTEpAH3sQCpwShzmpwRJqyz6F4V783X3g/ud5wY6VKaq84bh0MpyGzm
	dv7IBH57
X-Received: by 2002:a05:620a:31a8:b0:949:a03c:a6fe with SMTP id af79cd13be357-94b0038dd05mr385629785a.61.1797104474662;
        Sat, 12 Dec 2026 11:41:14 -0800 (PST)
Received: from [172.17.0.2] ([20.55.125.208])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94b78dad037sm10499085a.26.2026.12.12.11.41.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 11:41:14 -0800 (PST)
Message-ID: <6b1da35a.010f205a.f0956.7526@mx.google.com>
Date: Sat, 12 Dec 2026 11:41:14 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============4806106499566638826=="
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
To: linux-bluetooth@vger.kernel.org, 17868388227@163.com
Subject: RE: Bluetooth: hci_conn: reject duplicate connection handles
In-Reply-To: <20261212171941.11880-1-17868388227@163.com>
References: <20261212171941.11880-1-17868388227@163.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============4806106499566638826==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1241311/

---Test result---

Test Summary:
CheckPatch                    FAIL      0.76 seconds
VerifyFixes                   PASS      0.12 seconds
VerifySignedoff               PASS      0.12 seconds
GitLint                       FAIL      0.33 seconds
SubjectPrefix                 PASS      0.12 seconds
BuildKernel                   PASS      31.08 seconds
CheckAllWarning               PASS      34.80 seconds
CheckSparse                   PASS      37.33 seconds
BuildKernel32                 PASS      30.64 seconds
CheckKernelLLVM               PASS      32.00 seconds
TestRunnerSetup               PASS      740.29 seconds
TestRunner_l2cap-tester       PASS      15.70 seconds
TestRunner_iso-tester         FAIL      19.02 seconds
TestRunner_bnep-tester        PASS      3.17 seconds
TestRunner_mgmt-tester        PASS      89.10 seconds
TestRunner_rfcomm-tester      PASS      4.54 seconds
TestRunner_sco-tester         PASS      5.61 seconds
TestRunner_ioctl-tester       PASS      4.69 seconds
TestRunner_mesh-tester        PASS      4.56 seconds
TestRunner_smp-tester         PASS      4.36 seconds
TestRunner_userchan-tester    PASS      3.20 seconds
TestRunner_6lowpan-tester     PASS      4.47 seconds
IncrementalBuild              PASS      28.22 seconds

Details
##############################
Test: CheckPatch - FAIL
Desc: Run checkpatch.pl script
Output:
Bluetooth: hci_conn: reject duplicate connection handles
ERROR: Please use git commit description style 'commit <12+ chars of sha1> ("<title line>")' - ie: 'commit d5ebaa7c5f6f ("Bluetooth: hci_event: Ignore multiple conn complete events")'
#90: 
already belongs to a different connection. d5ebaa7c5f6f ignores a

WARNING: Prefer a maximum 75 chars per line (possible unwrapped commit description?)
#104: 
  sysfs: cannot create duplicate filename '/devices/virtual/bluetooth/hci0/hci0:1'

total: 1 errors, 1 warnings, 0 checks, 19 lines checked

NOTE: For some of the reported defects, checkpatch may be able to
      mechanically convert to the typical style using --fix or --fix-inplace.

/home/runner/work/bluetooth-next/bluetooth-next/src/patch/15083902.patch has style problems, please review.

NOTE: Ignored message types: UNKNOWN_COMMIT_ID

NOTE: If any of the errors are false positives, please report
      them to the maintainer, see CHECKPATCH in MAINTAINERS.


##############################
Test: GitLint - FAIL
Desc: Run gitlint
Output:
Bluetooth: hci_conn: reject duplicate connection handles

20: B1 Line exceeds max length (82>80): "  sysfs: cannot create duplicate filename '/devices/virtual/bluetooth/hci0/hci0:1'"
##############################
Test: TestRunner_iso-tester - FAIL
Desc: Run iso-tester with test-runner
Output:
Total: 213, Passed: 212 (99.5%), Failed: 1, Not Run: 0

Failed Test Cases
ISO AC 6(ii) CIS 0xEF/auto - Success                 Timed out    2.009 seconds


https://github.com/bluez/bluetooth-next/pull/1360

---
Regards,
Linux Bluetooth


--===============4806106499566638826==--
