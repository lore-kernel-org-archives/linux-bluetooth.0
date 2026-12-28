Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798489380;
	b=BEhUpQwoh0ah8JHoqunHuo9tw9UDzHrP3+NtvWXfLzIV6GEA3rs8xYnbTRItpINl6CJh
	 ux3RR9qM6ObvUt97Utb7HmH2iHl8oJ2RsqE2wrP/cou+rXdFmamTVXZtt8sILHfiSudfw
	 Dv7EXUDUBVVhC0FAb7oUi9U0GpFSvTjE+m6+zKcS6/nTmH6E5AJJ+dRrxG8f0IYzuXH6U
	 Sb/dZQtl+gr3LIRlj2pC5oYVpsgf0yVuNIlFvMiv+qXS0ney5KeHFwOBtHoeHVLRdH0jF
	 Y0Ry402/m4jM6oKZpofcPtP7dW/eBDpG9KFbnVLPnHMuI9EG/3gTvLZwdJGVMPQs2KA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798489380;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=3MrDIFhfisETkY3VHyJQkwgTcqdSYBd3GefgcdHP6VA=;
	b=muRzhjAkKXYWIfM2AEfKFm7a28T8fQdH1e+FzvEd8B4HnyCSNqH+sHr7iYeiYpgC9CcC
	 BZWMwqzeqXDOXPRcwJQSs8X0kf6DGk361mAKRNIAnC/6vQbvEi/frFpBkBjYtUXqRQXFf
	 lvj80hJCRcKiWwWvaZtUK1b4Sidvm9owEH/SxCUvM4ZP4gRzOnzDe3VnVOdu7TGCSdfWm
	 oqXvxMfwKhbL86ZTca4kF5k3t4DaQQuHJvFsa/jp6Q1lwjg/aFX5onXHzQRI1fMHOEjlO
	 Z7wgJVN70ZfFCkK7l7yIrYdwkS6EblwA/oqvYYcQli0vFaB3xIYeN12r5/9z8C/TGtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nkkYtgzl;
	arc=none smtp.remote-ip=209.85.219.48
Received: from mail-qv1-f48.google.com (mail-qv1-f48.google.com [209.85.219.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4266606A683
	for <linux-bluetooth@vger.kernel.org>; Mon, 28 Dec 2026 20:22:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4266606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nkkYtgzl
Received: by mail-qv1-f48.google.com with SMTP id 6a1803df08f44-924bb787515so51208906d6.1
        for <linux-bluetooth@vger.kernel.org>; Mon, 28 Dec 2026 12:22:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798489379; x=1799094179; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=3MrDIFhfisETkY3VHyJQkwgTcqdSYBd3GefgcdHP6VA=;
        b=nkkYtgzlKxvOphc62dm3bnNieFLNjjuoPSgRUjNAEOfOloPTcSYp5MrcFJYZ78KLZU
         qXuISXClvTksW9TeWs4jGoR0zwelpn1gfSKJjSoGNV1PljtqH2AaEyAH53BdU3fE5ejk
         Kd9EwRl6jXzOnjj7TtJrHDCfC/ja7ikTkv2qCQ2bkz1KxqL9LtyoigsSSYFLYF5lTo/v
         5MiZScD7cPIut+xBjAGLliZID1pKhoa2RLmCsm9FICMniipAEvlsCPW94+dnh7FSDx1d
         pHMM0NfzJ17mxg//g6QVbzYMYqFZ9ZrsKz6wqj3NFAcdK3eh6qOGIRaMPNh/YiSu3nNW
         a8/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798489379; x=1799094179;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=3MrDIFhfisETkY3VHyJQkwgTcqdSYBd3GefgcdHP6VA=;
        b=sMqoMB1neD8KW7ZUtvIIL68/brPGvFK/iaK/yj7mLKqOp5UqXyhaZvK7VNohYUsuI3
         X0ZsGmql1cjr+WbRgtlPMbTohmsD/9TWD/wnjuHV281LGxJZUlv2Ecn1t+HZrtUHKdxQ
         x5VBs6c+l4osFXel4kFUgdMyqhKr8aCuN7ZHi8sH2vLkv+iKx2EKPyEps1lJGedP3I2/
         bVoFehuTxwSzVdXm7tsKvG/efn5Rqe1F80strZtPZYh1y9Q8CC2nS8JZF6JUTmqn1n1p
         jcZHx5ko0xvoDamgwcKwv9o6YWFQGQVFw6FFf2TARpYf3r/8PBv+aa9hl/9+T56z2KCw
         rsww==
X-Gm-Message-State: AB4q+uGrdMCj5/+/b5dHbT8aq7puZe7ZoTeT7QxMbAZeX4YagVq8NEy1
	Hevfg67judw6BZHW52EWzS9tg+pYkix8e6BytesBTyhKi0Usxb/3kx32dnmbPg==
X-Gm-Gg: AZFdTZe8zsajJtu5FSwfr1Y5w5ItBKO4qI++hyCRuEhmFFj4/mXtnmTLZ+247Fq5lXR
	UrNKOl1kH3qk8M4n+n670rGy4Iy1Nx+7eOs5QMieKFJOyNErCyGDvoIVGTSe/whi5x6uHSznAMp
	UngrmCxOzGf/tqySZZIxY6ayP+PjJNhv02QFThWjdda+0sKIzgcwnySZf9pSjS7ZbYK/JIS+pZE
	nUA/dlgPUsojxlYjpLsFTDblzo6wREIScUSDKFhOMpqZv9xvh37hoE5dDfy+Yu5BlQ4Eucvwk8Y
	E7zmoU8c0ClvouAb3ae1Mz2hZZVzK8PyVXPGhc6e5jnYtrLwPgyl7NHIQiugFEvUQzuBTYElXC3
	tnM8iM+hK0OKlrJkyYifYuHaQs7YeeA0HahBscPgGHmp7qRdAVZ+TVdYgqwRJAMkshEinD6XBt+
	n/y8E/5CfaPCz/3YLI+dlLO4yl6OGwL65pnUPB8PtqoteXLhUwDOT4cHSlbKVfLKeYCEbWsyTVX
	llri7eJVxRLrPb2q7DdYYs7Kv5gdl2YYZv9TQ2A62lfNIrL3na4JG85jsAm87HS7DOZ5W59NitP
	a3utM+E=
X-Received: by 2002:a05:6214:4907:b0:924:89b6:4025 with SMTP id 6a1803df08f44-9249fd7d0d6mr323230546d6.48.1798489378533;
        Mon, 28 Dec 2026 12:22:58 -0800 (PST)
Received: from [172.17.0.2] ([51.8.188.168])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9249e3907aesm179298166d6.45.2026.12.28.12.22.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 12:22:58 -0800 (PST)
Message-ID: <6b32c522.5304399e.7c6eb.d964@mx.google.com>
Date: Mon, 28 Dec 2026 12:22:58 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============4933494516142279925=="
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
In-Reply-To: <20261228122322.541639-2-rolandschober1968@gmail.com>
References: <20261228122322.541639-2-rolandschober1968@gmail.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============4933494516142279925==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1255312/

---Test result---

Test Summary:
CheckPatch                    FAIL      10.29 seconds
VerifyFixes                   PASS      0.13 seconds
VerifySignedoff               PASS      0.13 seconds
GitLint                       PASS      2.12 seconds
SubjectPrefix                 PASS      0.77 seconds
BuildKernel                   PASS      30.08 seconds
CheckAllWarning               PASS      34.74 seconds
CheckSparse                   WARNING   37.08 seconds
BuildKernel32                 PASS      30.19 seconds
CheckKernelLLVM               PASS      29.88 seconds
TestRunnerSetup               PASS      689.31 seconds
TestRunner_l2cap-tester       PASS      17.10 seconds
TestRunner_iso-tester         PASS      13.11 seconds
TestRunner_bnep-tester        PASS      3.26 seconds
TestRunner_mgmt-tester        FAIL      88.16 seconds
TestRunner_rfcomm-tester      PASS      4.67 seconds
TestRunner_sco-tester         PASS      5.60 seconds
TestRunner_ioctl-tester       PASS      4.65 seconds
TestRunner_mesh-tester        PASS      4.51 seconds
TestRunner_smp-tester         PASS      4.38 seconds
TestRunner_userchan-tester    PASS      3.23 seconds
TestRunner_6lowpan-tester     PASS      4.49 seconds
IncrementalBuild              PASS      108.35 seconds

Details
##############################
Test: CheckPatch - FAIL
Desc: Run checkpatch.pl script
Output:
[RFC,v5,1/6] Bluetooth: hci: Add Periodic Advertising with Responses definitions
WARNING: Non-standard signature: Assisted-by:
#132: 
Assisted-by: Claude:claude-opus-5-5

ERROR: Unrecognized email address: 'Claude:claude-opus-5-5'
#132: 
Assisted-by: Claude:claude-opus-5-5

total: 1 errors, 1 warnings, 85 lines checked

NOTE: For some of the reported defects, checkpatch may be able to
      mechanically convert to the typical style using --fix or --fix-inplace.

/home/runner/work/bluetooth-next/bluetooth-next/src/patch/15130160.patch has style problems, please review.

NOTE: Ignored message types: UNKNOWN_COMMIT_ID

NOTE: If any of the errors are false positives, please report
      them to the maintainer, see CHECKPATCH in MAINTAINERS.


[RFC,v5,2/6] Bluetooth: PA: Add periodic advertising sockets
WARNING: Non-standard signature: Assisted-by:
#184: 
Assisted-by: Claude:claude-opus-5-5

ERROR: Unrecognized email address: 'Claude:claude-opus-5-5'
#184: 
Assisted-by: Claude:claude-opus-5-5

WARNING: added, moved or deleted file(s), does MAINTAINERS need updating?
#307: 
new file mode 100644

total: 1 errors, 2 warnings, 0 checks, 1236 lines checked

NOTE: For some of the reported defects, checkpatch may be able to
      mechanically convert to the typical style using --fix or --fix-inplace.

/home/runner/work/bluetooth-next/bluetooth-next/src/patch/15130162.patch has style problems, please review.

NOTE: Ignored message types: UNKNOWN_COMMIT_ID

NOTE: If any of the errors are false positives, please report
      them to the maintainer, see CHECKPATCH in MAINTAINERS.


[RFC,v5,3/6] Bluetooth: Keep other advertising off the train of a PA socket
WARNING: Non-standard signature: Assisted-by:
#157: 
Assisted-by: Claude:claude-opus-5-5

ERROR: Unrecognized email address: 'Claude:claude-opus-5-5'
#157: 
Assisted-by: Claude:claude-opus-5-5

total: 1 errors, 1 warnings, 0 checks, 356 lines checked

NOTE: For some of the reported defects, checkpatch may be able to
      mechanically convert to the typical style using --fix or --fix-inplace.

/home/runner/work/bluetooth-next/bluetooth-next/src/patch/15130161.patch has style problems, please review.

NOTE: Ignored message types: UNKNOWN_COMMIT_ID

NOTE: If any of the errors are false positives, please report
      them to the maintainer, see CHECKPATCH in MAINTAINERS.


[RFC,v5,4/6] Bluetooth: PA: Set the periodic advertising data with sendmsg()
WARNING: Non-standard signature: Assisted-by:
#138: 
Assisted-by: Claude:claude-opus-5-5

ERROR: Unrecognized email address: 'Claude:claude-opus-5-5'
#138: 
Assisted-by: Claude:claude-opus-5-5

total: 1 errors, 1 warnings, 0 checks, 156 lines checked

NOTE: For some of the reported defects, checkpatch may be able to
      mechanically convert to the typical style using --fix or --fix-inplace.

/home/runner/work/bluetooth-next/bluetooth-next/src/patch/15130165.patch has style problems, please review.

NOTE: Ignored message types: UNKNOWN_COMMIT_ID

NOTE: If any of the errors are false positives, please report
      them to the maintainer, see CHECKPATCH in MAINTAINERS.


[RFC,v5,5/6] Bluetooth: PA: Add Periodic Advertising with Responses
WARNING: Non-standard signature: Assisted-by:
#174: 
Assisted-by: Claude:claude-opus-5-5

ERROR: Unrecognized email address: 'Claude:claude-opus-5-5'
#174: 
Assisted-by: Claude:claude-opus-5-5

total: 1 errors, 1 warnings, 0 checks, 503 lines checked

NOTE: For some of the reported defects, checkpatch may be able to
      mechanically convert to the typical style using --fix or --fix-inplace.

/home/runner/work/bluetooth-next/bluetooth-next/src/patch/15130163.patch has style problems, please review.

NOTE: Ignored message types: UNKNOWN_COMMIT_ID

NOTE: If any of the errors are false positives, please report
      them to the maintainer, see CHECKPATCH in MAINTAINERS.


[RFC,v5,6/6] Bluetooth: MGMT: Add the PA socket experimental feature
WARNING: Non-standard signature: Assisted-by:
#127: 
Assisted-by: Claude:claude-fable-5-2

ERROR: Unrecognized email address: 'Claude:claude-fable-5-2'
#127: 
Assisted-by: Claude:claude-fable-5-2

total: 1 errors, 1 warnings, 0 checks, 103 lines checked

NOTE: For some of the reported defects, checkpatch may be able to
      mechanically convert to the typical style using --fix or --fix-inplace.

/home/runner/work/bluetooth-next/bluetooth-next/src/patch/15130164.patch has style problems, please review.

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
Read Exp Feature - Success                           Failed       0.020 seconds
Read Exp Feature - Success (Index None)              Failed       0.019 seconds


https://github.com/bluez/bluetooth-next/pull/1465

---
Regards,
Linux Bluetooth


--===============4933494516142279925==--
