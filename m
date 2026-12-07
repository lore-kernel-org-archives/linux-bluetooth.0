Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796662835;
	b=oHe53qrSNTYJF+HZREApCvtxeEHnIhUYi4Y1X6dD1XRMjvOgPQHvoXoBwifjv6lPOGyU
	 1KwojJOS6zJkkx1bN9t/ACwlf7WAAas4EGA51+E55bwR+v/w2oSANYUqRtnQUqPsEZOzw
	 jMvdXQ6YUOuRlHMiWGQFNRlTwTH3FjQkpz2nz9vUkT/9wd6UXnkAC1TadXfmBasFgLx/+
	 /vkkUukxJKnc7+KhGQxW1PQfBv8OSBErDTTyw+vnSA3t00LgNa4qr7X3o5kqv8Crnsky6
	 9rj21C5uZiUpc1HJDY4QDdBzKGjwwZUg4cu/43z+aB3k+lYo6wRxY6hRli2Y5QuMEeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796662835;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=kDWUmaoNkH6lDEn+O1QFawq3YB1sod6nm0Xf2YsoqL0=;
	b=zcG3Hr87xEGO0l19LKPXVAhmEewaMmN9HAATG93bomqkrIUhZN3Oke/qr04oDcvvCb7f
	 aU1KXtr1kgzuREod+UwAdvygNdf81ZClzdOCvQZkYocYBonPF6/Q7efTiIAYmzEzyhS7O
	 4KVDgIeaQ3THk3cdnNY7nleZ2ZcjTU+lG85OPcg/Jo1hhO73XCly1TrvTo5Eq1jiEqmEl
	 KB4fXOsqwwPfakIKdysAzyZU544iCpDe149wuIydqdEryESEqSPzwQb9kj4bGO9bE2mpZ
	 zO/F6SUFFjpz4P3gomO5/mWl5HIu+f2WRxXXSJxKLFfPBLToIfh9+O2ZR2HYEL1Tv/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N6IUlhH8;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DF30606A332
	for <linux-bluetooth@vger.kernel.org>; Mon,  7 Dec 2026 17:00:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DF30606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N6IUlhH8
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38747f42472so5715812eec.0
        for <linux-bluetooth@vger.kernel.org>; Mon, 07 Dec 2026 09:00:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796662834; x=1797267634; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=kDWUmaoNkH6lDEn+O1QFawq3YB1sod6nm0Xf2YsoqL0=;
        b=N6IUlhH8qKFTVZl5JzeJP2rJeBR2+lUtDGlfI59n3ihGi+nbh8dhUjpJynOm79TzEW
         /kOqBICeN4kfNY+O8zIIqzztemi6p0uvPQNqCKnKFjiWN/NA1LywmCOD5KrUz7wjB0rh
         RuoQb2EEYOZnhNT3ixEhHdqRogH3rdWC4rB/wy0bbVES2XBPBLe4Uvjz+bJDTm5SzJlW
         +uMwq2XUVmnpd4Yzz64N2KX/ReEK3VR2LzZxesyoPEielPOptm4EqUEQmucgXG5uFkzM
         naoZffWp6WN0yHdEmx4pLyHBgN5Os7jsJ45FxSmCSvdg7rokkvjPxvTb3G9cMCVhlzqJ
         BMJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796662834; x=1797267634;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=kDWUmaoNkH6lDEn+O1QFawq3YB1sod6nm0Xf2YsoqL0=;
        b=qTZuawMPs9BgCatauCw+M4R98GrFR/uQvZ43y94axcYa0Xj/HK4h6ktknn6FUSrqXH
         q4GjsDIkOfWOK2qFNiDwp0bAO4wDZiExfoPwjbfrDJ8yW/WAJxhvsbwMnrzcgrIaZ4Ln
         avJl0Q9qc1awZ2S2fQHsT8EehSCJ+br/Ia6rjUVR57WXqfTnfPWqAafQ25qIWzGDfln1
         NzjlctKoIIFnqMwSNz7xPKACMYZPBKOAlYXmRB7WXpqYkOLMaX8UrGec9bI6YpQHMVcQ
         jUtxfdAkZa5gTsrVCWi5EHYUDYvc3CMbhDBvIQ39gpa9NhZMnLhlFKVQzAC5FklKwL8w
         1a7Q==
X-Gm-Message-State: AB4q+uFCUBbsH/4INN+uw5GbOm3mEnaqHNtMVNHNzFe9Gtwn9f1fLUqT
	jX0hAg8qK5RXoZpVRmnMKNL9uEUaAbrIY0EBKaTO1qxJeHoGKAjjAyXCOQb0TA==
X-Gm-Gg: AZFdTZdRQr2/l+tlCvrPafl8g84yA4hp2GiwYUrehHo0LKttyQ0rtnaty+d8GV4Dy2G
	GLT8sGZRmha2J21YyCKiU/rNwfM5cyb6iZBjTdErPbBkyyWiWpkdfiYPb1LUvc1+a/T+DGAl2ct
	YKPikmYCGBC/7USMdrXrvEmFM+fH2Z8ZbmgMg+V9Peb/TAA7yQzblPteHlaYg9/l62kABeS2MIp
	iBLYm8CrW5NHX9im/2pJmXcuzXSyMwfQwvw4jEt9+tJ7UshZ8RirHAzrBbXJoYrOA7kYJ9fXECm
	40pVNRBUvKDRLspkdYspUQzHRhPaDRBjDs3GOjbCDv58RuVW1s8yPj/cS5STgev5tB9YvLlzAl1
	1oQNgNSPsvp1Oa5HgJduxdgYolw4hNT/c7/EJ8sQofxchwGGABUwmX3H7mWViyrvRRQLAcL9ZeE
	iOqiWWXQl955afTJaPOgswyNcb6LuI9wfAeZWtDEsUCKxHhX0hc+EcCzhodfwtdf8i0SGxpLFvI
	/cB1knoZ3piI28RN0HiHuML7KgxTFeuJMHYMV6AootF6v2uswxH8kw0Btpw328=
X-Received: by 2002:a05:7301:705:b0:387:52b8:e54f with SMTP id 5a478bee46e88-38752b8f28fmr10997282eec.10.1796662834128;
        Mon, 07 Dec 2026 09:00:34 -0800 (PST)
Received: from [172.17.0.2] ([13.71.229.249])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521c17a3sm47635324eec.11.2026.12.07.09.00.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 09:00:33 -0800 (PST)
Message-ID: <6b16e631.3c4bd951.62a9f.5d5c@mx.google.com>
Date: Mon, 07 Dec 2026 09:00:33 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============3439047625486080966=="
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
To: linux-bluetooth@vger.kernel.org, deaner92@yahoo.com
Subject: RE: [v2] Bluetooth: hci_event: Ignore BR/EDR-only events for non-ACL links
In-Reply-To: <20261207050802.549876-1-deaner92@yahoo.com>
References: <20261207050802.549876-1-deaner92@yahoo.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============3439047625486080966==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1233878/

---Test result---

Test Summary:
CheckPatch                    FAIL      0.71 seconds
VerifyFixes                   PASS      0.09 seconds
VerifySignedoff               PASS      0.09 seconds
GitLint                       PASS      0.32 seconds
SubjectPrefix                 PASS      0.08 seconds
BuildKernel                   PASS      32.69 seconds
CheckAllWarning               PASS      36.36 seconds
CheckSparse                   WARNING   39.13 seconds
BuildKernel32                 PASS      32.82 seconds
CheckKernelLLVM               PASS      33.30 seconds
TestRunnerSetup               PASS      766.69 seconds
TestRunner_l2cap-tester       PASS      15.16 seconds
TestRunner_iso-tester         PASS      15.55 seconds
TestRunner_bnep-tester        PASS      3.14 seconds
TestRunner_mgmt-tester        PASS      89.13 seconds
TestRunner_rfcomm-tester      PASS      4.49 seconds
TestRunner_sco-tester         PASS      5.63 seconds
TestRunner_ioctl-tester       PASS      4.66 seconds
TestRunner_mesh-tester        PASS      4.50 seconds
TestRunner_smp-tester         PASS      4.35 seconds
TestRunner_userchan-tester    PASS      3.19 seconds
TestRunner_6lowpan-tester     PASS      4.43 seconds
IncrementalBuild              PASS      29.17 seconds

Details
##############################
Test: CheckPatch - FAIL
Desc: Run checkpatch.pl script
Output:
[v2] Bluetooth: hci_event: Ignore BR/EDR-only events for non-ACL links
WARNING: Non-standard signature: Assisted-by:
#174: 
Assisted-by: Claude:claude-opus-5-5

ERROR: Unrecognized email address: 'Claude:claude-opus-5-5'
#174: 
Assisted-by: Claude:claude-opus-5-5

total: 1 errors, 1 warnings, 0 checks, 49 lines checked

NOTE: For some of the reported defects, checkpatch may be able to
      mechanically convert to the typical style using --fix or --fix-inplace.

/home/runner/work/bluetooth-next/bluetooth-next/src/patch/15060376.patch has style problems, please review.

NOTE: Ignored message types: UNKNOWN_COMMIT_ID

NOTE: If any of the errors are false positives, please report
      them to the maintainer, see CHECKPATCH in MAINTAINERS.


##############################
Test: CheckSparse - WARNING
Desc: Run sparse tool with linux kernel
Output:
net/bluetooth/hci_event.c: note: in included file (through include/net/bluetooth/hci_core.h):


https://github.com/bluez/bluetooth-next/pull/1299

---
Regards,
Linux Bluetooth


--===============3439047625486080966==--
