Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796180452;
	b=eZUyX6TcoAg82rnx7FCgItnPURco4cFDhx46H8PVBgIR5QcJYfijZj0T08dD910A/gzm
	 Moe+nbgZCy2KbZwXGwgZMYqUgnk2O5YIfWxrzoqV4Y+LRyy/ynSG2lYWiuD63PKVs4u7s
	 nD10n0xgV2YyDck4aGTcKV5YiRx1e6Q8Velm1hLkJdgvSYfOA7mBifrR1Z6ifXFqthP6j
	 wLxTBeLiKQHxLUFsmIvlZt0c9YiE1NPLZSnPVcQWofHYAQBG6IIlSzSlnRxYsAqjamZ+K
	 R6+C8pnHfXCpAhv8rcOdWQd7k2W8ygkK4uQwSmmxFI9QmlDel4qMkiCYZCip7erbeYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796180452;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=q64nYierMFXVMSvT9ekmIHDghuryAyl5vVyWB2D77Fs=;
	b=YdHgTTBCkjMHfNYhQuAZvtDQ29OklEF6lAhrD9ndM2S6Y3NsgfczHCMOuBtYadMb9MgE
	 jmS4UAIca0mYPsCJqec60o1hLItTwUzeEOWoeqLsxC5G9+xBSDaasi0niFEwAYX/TKY9T
	 UizgGsCMQho7t3uSUvIykH1FGQeoJjFKkAn0M4ab9sMJzM1ER8X2nyS5oQpNqzIftvZtZ
	 ShgWFIxP92FyaBLGzgMcwKFXwxJomyDs6aIaBMh9UPLWouNkD5pQU9XeXtqc+8wl23f2Z
	 VlhIcBGmlvr4z+iX737CvqdtzomlUaml2Uavs1BrJhG+QnQtuf/hcUCj13NkEnnWwRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e+QESIQZ;
	arc=none smtp.remote-ip=74.125.82.44
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70AE6606A31A
	for <linux-bluetooth@vger.kernel.org>; Wed,  2 Dec 2026 03:00:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70AE6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e+QESIQZ
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-1b589050416so6051522c88.0
        for <linux-bluetooth@vger.kernel.org>; Tue, 01 Dec 2026 19:00:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796180451; x=1796785251; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=q64nYierMFXVMSvT9ekmIHDghuryAyl5vVyWB2D77Fs=;
        b=e+QESIQZHlSNU2eMRCaPDgKycyoU3+EdgpmqihrDPYL9qGBsdww3r1M64Q14RlwY1V
         eIHM2nkAFbqiVvyd8+cWTYVRq21RThu8NOzVKIZMrj1YSMe9LmMi8ex7OeK5T5i1ouBk
         3WfLbNgK97Ak2Dfmh7Ihn7x2y7qqeObi6LLBzAUCQCIh67DDMty5Yu0Iv1kv42Y7Lzp1
         2wiMBQc1Q/yAnjh3O07FnFRkXn6Ml7U6+jblEaLKdIO9YUj5MpaJi+TEIR0hwde8UU8P
         rBe74NJX3gWtaj+GsV+tMcw2qMsNa29NFeJsoqJy4NAMMKz3KR5CP+kDQOejEd9IGDcw
         SxLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796180451; x=1796785251;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=q64nYierMFXVMSvT9ekmIHDghuryAyl5vVyWB2D77Fs=;
        b=SkSgx2OMJQB/H7CDAVCTKp7f0oFc3YKDXtrqi3Pu3LVObGVzYfzdYmW3vT8N5W9izp
         z7HL5wIN5RM7+ww8Tct8FH7hxxGKXwXbLBkyO5jGIrs2wZwQUKnnyAPJVwIPWr8ahATa
         zprmhubuAfWqC6TvVo6bXctdmyb0A1eUP/SscwnzRPj2nrGcO3pLzJyhDjIO0Mvc6DrV
         1enSTmbXm2wqTXT/rcwi6kAADdBZXdEMz+j0o5k7Lnb9CH6/e13q5KCcDzjsdqylyuZ/
         9oBE/GomPv3YiU5lxAfoS+5rQ/LUCv7GOFVHCkM6mJxAjh0JPpdyK2S8lQxCVdl0IkQe
         VC4Q==
X-Gm-Message-State: APuU4Z/rh5mjSvxMMOx+ZePyjORDicwAEELzXjI2iakaQGqXgJX4wKOE
	O5R6jhSs96ZHGANZhzPiu8fk0RWNTg1xRoElPjhS1C418DBwcqj7dHQfLwP3PWYr
X-Gm-Gg: AZFdTZdutWXdOcG4HFxkc8y4cnL7HdTUEis8+POZJp2OrowPWua1PUZC8Z73Gst/6mC
	zN3cwr2BxQSBTHHZj1qYcdGzyowdxyM0qu/8hOwlZfhikN4vgPFhe8X14w4Rd04BCMJlD0b69dG
	wQak7M2M9TgtVhOv+aeJ2h3I9RC9znYHuPoqKGbECso68c3hnM4buV0wyTlxT3DxEr9gyW1atRt
	eTozKx8wyB8QpBcnRzFqSA8QkI89OOB94dD/JaDkMgOR0mwrKEoq60A0oTOJK1AmUt7gUx6/a9V
	FEx/AwPvASGqEbdjwr3SAc463+inH5J7UChgeiPmqg61y/B/S4Cfo/hYfRRPrpdxLt1LZbQChMr
	rj/yrvt7s+JoGZshnBbe1SGhd2UoyJQnuctbsD9AtmjMyStcGUsEA1WdWV6ZJkCc0U+EikF1GNs
	sTiPQNf6sB1QMxwBDKHNxXqogpReCAdL1jl16b5n2GqEW9LrKXyrcOcUb/MS6wq7FptRmG+1Mw+
	RA6eECjqeMHBVKxLw37Um+bacMZJbM7MmpgrI0z3HpYz+lItJoGgRpi3FcPGqRMDJhbuZj0Lp3x
	ZoUFZAsXdw==
X-Received: by 2002:a05:7022:1586:b0:199:e38c:29a0 with SMTP id a92af1059eb24-1b55690e6e8mr43450542c88.31.1796180451247;
        Tue, 01 Dec 2026 19:00:51 -0800 (PST)
Received: from [172.17.0.2] ([172.182.247.159])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5567e2bd1sm86577402c88.3.2026.12.01.19.00.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 19:00:50 -0800 (PST)
Message-ID: <6b0f89e2.0a7c1997.164086.5432@mx.google.com>
Date: Tue, 01 Dec 2026 19:00:50 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============6814059895454559412=="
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
To: linux-bluetooth@vger.kernel.org, birk.skyum@pm.me
Subject: RE: [v3] Bluetooth: hci_qca: Reset the in-band sleep state on power off
In-Reply-To: <20261201-bluetooth-hci-qca-ibs-reset-v3-1-87a25a8dc998@pm.me>
References: <20261201-bluetooth-hci-qca-ibs-reset-v3-1-87a25a8dc998@pm.me>
Reply-To: linux-bluetooth@vger.kernel.org

--===============6814059895454559412==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1228449/

---Test result---

Test Summary:
CheckPatch                    PASS      0.55 seconds
VerifyFixes                   PASS      0.08 seconds
VerifySignedoff               PASS      0.10 seconds
GitLint                       FAIL      0.23 seconds
SubjectPrefix                 PASS      0.07 seconds
BuildKernel                   PASS      23.40 seconds
CheckAllWarning               PASS      26.92 seconds
CheckSparse                   PASS      28.88 seconds
BuildKernel32                 PASS      23.70 seconds
CheckKernelLLVM               PASS      26.04 seconds
TestRunnerSetup               PASS      556.86 seconds
IncrementalBuild              PASS      22.85 seconds

Details
##############################
Test: GitLint - FAIL
Desc: Run gitlint
Output:
[v3] Bluetooth: hci_qca: Reset the in-band sleep state on power off

86: B2 Line has trailing whitespace: "--  "


https://github.com/bluez/bluetooth-next/pull/1271

---
Regards,
Linux Bluetooth


--===============6814059895454559412==--
