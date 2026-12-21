Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797838150;
	b=aQvFW255ZFfQWJ+a2gKX1OVIWrVVnNsyu9WkpwhXarczW+TVH2+P/1QCrkG2ue3Ky6W8
	 q77+//3QKwcgEP63BtfIMbOeIsSvRmmXZiK57ITqB5NZl24NtW1RBzTx8ge1JtYVkjmd4
	 hO65R8GuYZM8HtmGJXJ6gSSPOQwseY1cA2SALmVcL4Zj4icd4Yx20QRpmibzs4M6G2gN2
	 QxKI9t85Gbxhp20uGycXQOWnpqUYz8L0ltfX1/7SFxkX5Y4w71uXdJ7FfNT1XvDGo7xwq
	 KKEl9VoOXw0kYGI6bUkGUaHwaYQJl0PCgtdsl+cEuIO3SofgeohSJoc3Cn4NGJ8HMpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797838150;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=T9PXw9NlTchR4e1dm547JFYbrvCIYIrCwUUgr38tnL0=;
	b=lNIVBwtlxFo5Oa/o6TppQ4dILmYTAbzFPm+VH/15RhW/GzIp+2rxx1mfKbMysx1SCVSB
	 rNNt1CK9CsJJdj0Wt7NRJpe2bzW5wG/FOn9AYvg1lNEk9OHfrP9j+ulWWXiDFAtCC5oJN
	 OJBbHpIonvgRPfCcZo9EYEscqYFtVd0Gzsk4kNVfJYC1bB7hk+wINv/u/KG+NZ+O/et2D
	 Hl+7ze5FMUkAYhJRtyMddIJ/FVhSPcJDLfTNdwoKqaUlUYZgDOF0DJi1vpSImqn+WhSow
	 sK1PudESDcevTQ3fFrX9CC71F8m40w57dPtZs7IJ2NEYg/1tWGYsePp1NSL7oj8Wxuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BfkxpT55;
	arc=none smtp.remote-ip=209.85.216.50
Received: from mail-pj1-f50.google.com (mail-pj1-f50.google.com [209.85.216.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77C27606A31A
	for <linux-bluetooth@vger.kernel.org>; Mon, 21 Dec 2026 07:29:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77C27606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BfkxpT55
Received: by mail-pj1-f50.google.com with SMTP id 98e67ed59e1d1-3b9b78c0fffso1036707a91.2
        for <linux-bluetooth@vger.kernel.org>; Sun, 20 Dec 2026 23:29:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797838149; x=1798442949; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=T9PXw9NlTchR4e1dm547JFYbrvCIYIrCwUUgr38tnL0=;
        b=BfkxpT55rX08vLhXsh6GT5kxDOrkZz07qxHZb6dDTWOGJOJtOveT6TmtpABdDsTHK1
         ED0lXZB5qAG6hnJ8TGyfUXvVSfplNGZsec3tVYaq1PRATFVcw92fvAdYYjnnCN9OEUDL
         y9Rrn9u+0UKBRZVJSTQtQyr5wskV3qmHxumQYEu+XOHz1LkV6w9Hjw9ccZEBTpq0TKiN
         hcRg5axGuP/3i3QpHdhYOfTpNltu5AKtLqUfzrISFH3CynIEAtK3k28d59YImsBx8ZOt
         5VoG2IBxCDycz8nIDQHUJnjBeXQbQbBpEqYptbbH3BWJDLIjPY8QXDD/rQqTtvihGjmh
         m9Rg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797838149; x=1798442949;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=T9PXw9NlTchR4e1dm547JFYbrvCIYIrCwUUgr38tnL0=;
        b=Zcs9vUep/O6pQ0hp2p2vTr6Z3bmfMSLIlwxXtOKCd/k72+EuWDwn5arGadodiGfY1V
         BCoqQ9kLV+ouQq97SptvG3hIrjTFRXgDvHmwDoKbtaRfTNSoY68xlXgaWl+IZgpETfkL
         a0Wk0qpC8L44CUm3L0vu7HOBzrRQ3hGjf0bEsEYTMkBLBTl3OuDnqPSLlBFlS991u27o
         H2Gu6dOx98Vpy6deBvwWPcP75nEf7jqFZX04qGe5fjnXD4pmQU9zQMhkxYmQ29+SlfUm
         wSWD5qylRAa3Qr9ypq4bavxX7av/cytQiun7KsH6SXYuGJNIbbRdp7TF4ZWWZLUe0DSc
         HgtQ==
X-Gm-Message-State: AB4q+uHfBe26JGTqCOmOZEhty4NHcQpS7XqcQqK55TqpZfdJLzrsEt/4
	DYqSUCptPXUKPErB8DF1u7iRI5a5+uNzjvLaipzpBQj4Ddhu8bTV2XK4I10mmA==
X-Gm-Gg: AZFdTZdNxaPWfyCcXI9sjCYlcpXbhpvcoH6YlVc4ET73AI/h2hwrdgL8F5it8pJBB+x
	9IplBaxtIBYRTFufl+Z6npHqgxr3P3LNJDqYaq71F/j+I9pj5IipcOZIIx4WMx3l913N0bNztFK
	zhedK0aUgbEOBC7FyRhZXS4g0HHBo1ZDhHL7MlVCdIOLPmhk2WjlcfTHHAbFqH/Lbc+BlP7/7mo
	4vjh7AQlZ5DAIY2YyoIHOBa17Umoo93vbrUhpbKDbBh9fBZNs8cWn+kGXzjKGgKjSuJGoJQ5kNf
	/G4+hivJjRp6u0F3wMpRhf18Sa2CVRNkAEO/m9AoF67aVqtlgbnVvOk78+y6jHEBMWuiopE6wa7
	rSjnvziPlTo7ywWYG6DT+XaTgSXc4IE0L2EfsmtJWL6sYNLXhC9dWQLymKzSfV8QlvAsELGyf1p
	RWUTOYgSaKmdSd1rSXggBjU5Qxez2BLqyFwW52h3RHFJUVZsePJDUO3di87MqaKYLOPAs6XOYLU
	NOMR+T8mqQi3fv+U62pB7rjQAeNSJACeZNCVAKy6Z1lZBv5t8qPelqVQ1pU3OEq2N9BtVLS2iIn
	m5dEVy6VKZfnmj8iszYFiJ+01O1d40alWNuI7sQiGSZGHyAeYbwfK2yhqQYj
X-Received: by 2002:a17:90b:2f06:b0:3b9:c7d4:4416 with SMTP id 98e67ed59e1d1-3b9c7d4449dmr3749850a91.47.1797838149300;
        Sun, 20 Dec 2026 23:29:09 -0800 (PST)
Received: from [172.17.0.2] (ec2-3-42-157-92.us-west-2.compute.amazonaws.com. [3.42.157.92])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9a6a30cf5sm11227352a91.2.2026.12.20.23.29.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:29:08 -0800 (PST)
Message-ID: <6b28d544.cc351456.251535.8ec4@mx.google.com>
Date: Sun, 20 Dec 2026 23:29:08 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============6593076075191863449=="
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
To: linux-bluetooth@vger.kernel.org, wangyang25@otcaix.iscas.ac.cn
Subject: RE: Bluetooth: hci_ldisc: add smp_mb__after_atomic() before wake_up_bit()
In-Reply-To: <179782946957.3834726.17877735251955936600@otcaix.iscas.ac.cn>
References: <179782946957.3834726.17877735251955936600@otcaix.iscas.ac.cn>
Reply-To: linux-bluetooth@vger.kernel.org

--===============6593076075191863449==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1249825/

---Test result---

Test Summary:
CheckPatch                    FAIL      0.39 seconds
VerifyFixes                   PASS      0.07 seconds
VerifySignedoff               PASS      0.05 seconds
GitLint                       FAIL      0.19 seconds
SubjectPrefix                 PASS      0.05 seconds
BuildKernel                   PASS      20.52 seconds
CheckAllWarning               PASS      23.65 seconds
CheckSparse                   PASS      24.97 seconds
BuildKernel32                 PASS      20.87 seconds
CheckKernelLLVM               PASS      21.09 seconds
TestRunnerSetup               PASS      489.22 seconds
IncrementalBuild              PASS      19.14 seconds

Details
##############################
Test: CheckPatch - FAIL
Desc: Run checkpatch.pl script
Output:
Bluetooth: hci_ldisc: add smp_mb__after_atomic() before wake_up_bit()
WARNING: Prefer a maximum 75 chars per line (possible unwrapped commit description?)
#83: 
Insert `smp_mb__after_atomic()` before `wake_up_bit(&hu->tx_state, HCI_UART_SENDING)` in `drivers/bluetooth/hci_ldisc.c`.

WARNING: memory barrier without comment
#120: FILE: drivers/bluetooth/hci_ldisc.c:188:
+	smp_mb__after_atomic();

total: 0 errors, 2 warnings, 7 lines checked

NOTE: For some of the reported defects, checkpatch may be able to
      mechanically convert to the typical style using --fix or --fix-inplace.

/home/runner/work/bluetooth-next/bluetooth-next/src/patch/15114608.patch has style problems, please review.

NOTE: Ignored message types: UNKNOWN_COMMIT_ID

NOTE: If any of the errors are false positives, please report
      them to the maintainer, see CHECKPATCH in MAINTAINERS.


##############################
Test: GitLint - FAIL
Desc: Run gitlint
Output:
Bluetooth: hci_ldisc: add smp_mb__after_atomic() before wake_up_bit()

3: B1 Line exceeds max length (121>80): "Insert `smp_mb__after_atomic()` before `wake_up_bit(&hu->tx_state, HCI_UART_SENDING)` in `drivers/bluetooth/hci_ldisc.c`."
9: B3 Line contains hard tab characters (\t): "	}"
11: B3 Line contains hard tab characters (\t): "	clear_bit(HCI_UART_SENDING, &hu->tx_state);"
12: B3 Line contains hard tab characters (\t): "	if (test_bit(HCI_UART_TX_WAKEUP, &hu->tx_state))"
13: B3 Line contains hard tab characters (\t): "		goto restart;"
15: B3 Line contains hard tab characters (\t): "	wake_up_bit(&hu->tx_state, HCI_UART_SENDING);"
20: B3 Line contains hard tab characters (\t): "	struct hci_uart *hu = container_of(work, struct hci_uart, init_ready);"
21: B3 Line contains hard tab characters (\t): "	int err;"
28: B1 Line exceeds max length (278>80): "`herd7 7.58` litmus verification: AArch64 release-only clear before `waitqueue_active()` load yields `Sometimes 1 3` (`0:X2=0 /\ 1:X2=0`, missed wakeup), fixed to `Never 0 3` with `DMB ISH`; RISC-V yields `Sometimes 1 3` without `fence rw,rw` and `Never 0 3` with `fence rw,rw`."


https://github.com/bluez/bluetooth-next/pull/1425

---
Regards,
Linux Bluetooth


--===============6593076075191863449==--
