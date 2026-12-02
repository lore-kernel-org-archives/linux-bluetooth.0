Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796180539;
	b=ty/xRW4RZRBTbsJctSa1yP9vEND6ksdMhml4ab02qZ1oLEoqjD+aUb98Qyp+XfkLedjg
	 eoE0VKaUn4WF4m8tXgY6Lz/5a5N1BObiGOoYjek5y2KHBFUaI9Xai1z4yg4EyoeeLw5ef
	 vtIK4j92PKd9Ydp/x1DB9riW7uX3mCr9OkMEgAlIR+pZ7idfmR3HdUCuFfqQ/lwgwPxCj
	 smSN8c4/FleFafHhD/i3D8NvRYtxZPmJ5IaeLEUrabib0luWnSXXCfjJnlNaui5yBkLCs
	 J2LFpGVi7mqdOngsF3k6FlPZauYHloQVWcVejhidSZDtatyECZO0QdWApm8r9X/0QBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796180539;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=0m1FOZwXfgj0Ywu+333wPNE5/jJq5/IXWQNB+2hAgXg=;
	b=3ldzqr/WyNf5SJywU6qZXF/B2im9mSDyVK1bYi3dznpsSwtn/bE71WYhggsjsIuTbOBw
	 8O5dtZiQ4FS3trtzgrhb1vpea41Kft/PdtNAfmfwbr5liyM01wsEDuu+oOdYq4XqfdwhI
	 WqMzLFtjGJgd3LVfeHtKH0po9uYkZT4Ok89C3byx13xDzLCPDUvgjnf/3U3iu3up2gDb6
	 jn0ZsUYsxSRIriL87yoWZBF0CCD6xoDRAjqHkTYE0SQJ7yLizIJM7X1ROiH8xX1jlbLZn
	 OF+c0qqhozvCYGt5nX5LNUeuV1zko5k9q3ob7NLIqgpz27qS57lKhGjKxNBS4UzAnqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hOU9TOHO;
	arc=none smtp.remote-ip=209.85.216.51
Received: from mail-pj1-f51.google.com (mail-pj1-f51.google.com [209.85.216.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C6CE606A322
	for <linux-bluetooth@vger.kernel.org>; Wed,  2 Dec 2026 03:02:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C6CE606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hOU9TOHO
Received: by mail-pj1-f51.google.com with SMTP id 98e67ed59e1d1-3b5489c6b26so2127770a91.2
        for <linux-bluetooth@vger.kernel.org>; Tue, 01 Dec 2026 19:02:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796180538; x=1796785338; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=0m1FOZwXfgj0Ywu+333wPNE5/jJq5/IXWQNB+2hAgXg=;
        b=hOU9TOHOpeJLSCxW2QO6URywOrVitfGzgouGRd5Nd95ARHquyiiD/vLU+P7hUrDWh4
         hv1H7YvLnVrsxuuFRa3fmvLTWlQyQeh9wSBRlvWN72XPc+3yZ9Vo+K2PMIlMSUJm9s79
         MI6EJ6MzcWJGmNyNDxVccDBfgGkRkNOXhXLL5QFveKeq+YC8PjkA89+BMAH1wCODytqZ
         /7JC/V7ffcjznrjkY9i1pCrtcd7mo+Gqe1FAXFDVd2VqD4QEAFpQWezupXwCiiQ+kPkz
         ZdanclTgxqJWsvT4O5knEfIUcrl46v5ucPXddXSJK5u5LfNyYCdXilFQtTdLCwvv+Slm
         OIlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796180538; x=1796785338;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=0m1FOZwXfgj0Ywu+333wPNE5/jJq5/IXWQNB+2hAgXg=;
        b=aSfELpXYt2h2PbEWd479AU9WteKfGkc6P47ERajsNyUSYsgOPvGjZqz6Xp3vetruyM
         4jSJYHubBRUeqaNd5lJdThemSA64iObUpX6Xno70OhBcihrdit27CYEOZoiP5GK3oX2E
         PeToJ5G5ys6sUv1QuaR+HN4YwMgYqN88eifu1SpisaTkxciwpgZbPb7no0kv8arc0f9W
         RN3qmDo8UH/Aokxk4I2pRJoVDDCNbNdH0DlTvaAhvIFiWQuM1VMdD00AE7XReQOx2cO/
         SrtlGhnaSAxcGhrDkDTZk77aScVTktsd2MLGrZEhdOIJu7ZJIln3qwIupToOXFg5hFQu
         9o7w==
X-Gm-Message-State: APuU4Z9fBAKMn9SusmUs483W2TVt83asA4wqLYtN5FGawQVgFHeRGepF
	7eMdyM4WYSJaozD2hTpPAy+cOGoUYa+aIucNlZT0JukjQOckH1Sz8cYf4GTuEQ==
X-Gm-Gg: AZFdTZe3gO4yeseT4HEEkIw96F7DLvxkg3i8T63r4+EFPWLUUhqaJicVtq7t2lx6xzA
	ie+hd4BCQttoYueXmIa+A2dHdEjBQA7ZBeVAOBwNAprLy+D2XN36FMXuysriKLRdhLEt6FITc/e
	vv8u/L63ZXjceKgOcWmtwEMPP/b2cXHOG7HZqkV1kN8UzZfv5fZ55IKgZMoPuEh9HmEuuVzyTj8
	zo+8b7YQByKnlxLei2oQ5lavJjAmvhF0gOH03ctRzwyAuIdWpd48Hugg8o7hitnOQwrkPVIDclU
	X8i4tU1plPSmdwj4ltF+J+nw+h71LfOBrKKpVZTKYguqzZZCVqD5YfoKyMgms50XhWXvxkht9me
	bEKQHI9J+t7zykOggszfLRSNvw3C3VlTarn5GDvgVesdK1tzM35HmAFj2rNoDD2p6hMJ5N905xu
	cIPrgETjaebYu46SltkpKoaw+0Baguzd9o5L6I/UVq3ide5RADq1/NMjtU4bClyHCqsIqEs7i0p
	J272isQJT3f2bcB7F9QTTnknCodag9QFYdR8uNA5WRz5rK3hkqe/XiodOJxab5Wg8WhkT5eqwtj
	GCMgK7zzAfVv0qC7nz58iNdZTs0j52PmteOLSriwtw==
X-Received: by 2002:a17:90b:3d4d:b0:3b4:691:d073 with SMTP id 98e67ed59e1d1-3b41c95b0c2mr39446447a91.55.1796180538421;
        Tue, 01 Dec 2026 19:02:18 -0800 (PST)
Received: from [172.17.0.2] (ec2-3-42-157-143.us-west-2.compute.amazonaws.com. [3.42.157.143])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b405ecbd0bsm62966090a91.15.2026.12.01.19.02.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 19:02:17 -0800 (PST)
Message-ID: <6b0f8a39.c9523cd2.49d5c.0fdf@mx.google.com>
Date: Tue, 01 Dec 2026 19:02:17 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============7765679661894319403=="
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
To: linux-bluetooth@vger.kernel.org, pocj8ur4in@gmail.com
Subject: RE: Bluetooth: mgmt: disable discoverable work before device lock
In-Reply-To: <179617721839.586907.4422760289421892430.c265-bluetooth@gmail.com>
References: <179617721839.586907.4422760289421892430.c265-bluetooth@gmail.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============7765679661894319403==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1228797/

---Test result---

Test Summary:
CheckPatch                    PASS      0.72 seconds
VerifyFixes                   PASS      0.05 seconds
VerifySignedoff               PASS      0.05 seconds
GitLint                       PASS      0.16 seconds
SubjectPrefix                 PASS      0.04 seconds
BuildKernel                   PASS      20.66 seconds
CheckAllWarning               PASS      25.07 seconds
CheckSparse                   PASS      25.44 seconds
BuildKernel32                 PASS      21.03 seconds
CheckKernelLLVM               PASS      22.27 seconds
TestRunnerSetup               PASS      494.28 seconds
TestRunner_l2cap-tester       FAIL      13.71 seconds
TestRunner_iso-tester         PASS      11.84 seconds
TestRunner_bnep-tester        PASS      3.13 seconds
TestRunner_mgmt-tester        PASS      84.88 seconds
TestRunner_rfcomm-tester      PASS      4.39 seconds
TestRunner_sco-tester         PASS      5.44 seconds
TestRunner_ioctl-tester       PASS      4.52 seconds
TestRunner_mesh-tester        PASS      4.43 seconds
TestRunner_smp-tester         PASS      4.28 seconds
TestRunner_userchan-tester    PASS      3.17 seconds
TestRunner_6lowpan-tester     PASS      4.32 seconds
IncrementalBuild              PASS      19.06 seconds

Details
##############################
Test: TestRunner_l2cap-tester - FAIL
Desc: Run l2cap-tester with test-runner
Output:
Total: 144, Passed: 143 (99.3%), Failed: 1, Not Run: 0

Failed Test Cases
L2CAP BR/EDR Client SSP - Success 2                  Failed       0.017 seconds


https://github.com/bluez/bluetooth-next/pull/1272

---
Regards,
Linux Bluetooth


--===============7765679661894319403==--
