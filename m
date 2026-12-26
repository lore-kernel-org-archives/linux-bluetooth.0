Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798285926;
	b=a2SX+83Grbx+uQt4QgscOU/LzQu9HzAmfiumfiJVYLtyWp2YSdHJCIiX4F05ZXER+kgP
	 8I1v9Vku1//2e0fb38ApAJlCLdAGnnSQ9s1txLkIHwBVNoy8lUbFUgYS5dyPt9ea35MJQ
	 yI11XHzTapCmH3c9gZBvFMr/iS/OFL9fSXhCFOLR3QWmKw5L/xHWerG3qIeFRtrzDh8wo
	 NqNR8QCcShiI8hLZnKMPey9IAn2meUAJPoC3nqRrb+15uajIgRYVkcTPS8dli90Ix8FNH
	 4rROVE/4PPWzGrnIR6wh7YBQFcMRJEP5kT89hlNqcGMHPj1JIaVaXV02iSMCHlUq51A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798285926;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=ID4gZ5Kv/uvQoj1qPhHrMxN4+CLfNRmwcduYny6Drxk=;
	b=tqFP8ZMP43n+MCGDJo+CNdQ2g+iNQH/5BeKHthPyVb7r+kqDxCvpyuwkU0wFnrOQi6vJ
	 1PT2diF5gnVRyhdX7eidaIdeAjxIqBDe2IFhu7dznx0SlKcxrxJ6HPCzuyayn1/CoNd2B
	 rmUAIXVlLbMnkZE242EUrXIF2PGEccgQcjLmyG0tArV5f+ULBDzByOMw4OJXd+tth1kWZ
	 ilIcdjs80RrYWoHab1I4n/24sPX6dYPd0unOmMdo70ExHfzLAAAMRp94Vve7rMyE1Oib0
	 LCoKBjlfSpZu5+01NbsfWEcwqjFeWuzf75sToy+DuU518tLvKYnLcZzexE2q7y9R9aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eznVKYAm;
	arc=none smtp.remote-ip=209.85.219.44
Received: from mail-qv1-f44.google.com (mail-qv1-f44.google.com [209.85.219.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13936606A31A
	for <linux-bluetooth@vger.kernel.org>; Sat, 26 Dec 2026 11:52:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13936606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eznVKYAm
Received: by mail-qv1-f44.google.com with SMTP id 6a1803df08f44-9248f394562so44537486d6.1
        for <linux-bluetooth@vger.kernel.org>; Sat, 26 Dec 2026 03:52:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798285925; x=1798890725; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ID4gZ5Kv/uvQoj1qPhHrMxN4+CLfNRmwcduYny6Drxk=;
        b=eznVKYAmGsHr40Rf7Hk2oi/ZAHpLg5k7USdQnOwY0kYuaGaJ4XUiZKQUTFnEn+gOzl
         XV5ZpAVko4fVQ+lJDvNdhxVYmvba9qdzu/2MzUaE1yM51YsJt2Lkat7gUrvFeXxqc6w+
         kion2GGaIUyery2b7R8nnl2A3VxThnVrI+itEkJX47Yh7jG1W4604I4Uvpl4Qd82ZN7j
         DDEjrOU+EnT7hmkqxdDk8QkXn87tMvp+qJvYwUrU0rTEgc0PfcUpfB7SQkOiaWiFt5ng
         uniXhC06Mgm1GnbpyHcXVM3JWOcISKBqj61J6VlPibb54dqAYaxCl/EGowIv080GPVfT
         ++sA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798285925; x=1798890725;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ID4gZ5Kv/uvQoj1qPhHrMxN4+CLfNRmwcduYny6Drxk=;
        b=GH84Tmiw6rwfKq4vnYTkFTCwddiJPRntrw+tj6/QnyJtUoOUmc3l6+8F11799TSRr5
         YyEAQ0ziqWxYcg6riuXTxTEQ+1fJ27GMHJnW4M5Y5/SY9OSlrYt661vyAnFrxxNGHYka
         RdZEpDL3gValSZW3pdIYnoDoXHBx5m4gZF8KfkKFvVzikXgUmc3/SxtrZGQhWRXE2Biw
         u5d3oF5BC0aouTzIgfLUlb9auvHTNZzqAXDUIcag9wxklBS+ASzp6z6a3egjN+M0Gfcw
         2kBA7+py+jgFjgbMG+M44kHHl6iPO40qtSvJuGVok9M8xgqwFX8t4RG2HeOv/hd0ynkt
         Umfg==
X-Gm-Message-State: AB4q+uHOK4hsjnvTeWWc4vRII/t/gnpgFjKMYnDzMDBsGdyw9n0WvTfu
	5UH72U/R5oIpaKtQmN1UClKRq84hDndj8kzs4TJp1GfVZapE9H2pLLwWiqplbg==
X-Gm-Gg: AZFdTZdZbkc6vzAlA37Z2qPBIgE7SV/lbW4g4FrUy8yFUtkP8i2PWcxr0j+8FO6UWqZ
	R4+mTIEbnJbZbswTJb21kkcLod859x0EIPEU4T3jO3xS1kbyLtjpYt6nuYzFFFMlDwrigMbXcQ4
	8laMALqqcrcfe+7aur7dX07IbFQHxQeM782BHuzAIaOKFV/yYjXrCO++cSCww1qvIvKEg7G2ik0
	rvqmVbfp5OvT5qB7U/UkbYOFDG2HpYzZImVfx4rD0Bna8Yr0ZVwMMpXGA/ijJzjZGIQzYRa93Vd
	23AaPzWzayHKGZ+wHf5c92kd8zxs/84sx9GPTTq9dOdwA87E9OfTxQoRaez0fD10T5vc1RIaGlp
	LQvQX6tIkPcHRIcAAa0fRQOhpx0rVQelNmSu03pZYv70xgTH0v1DlFNLdmgIiR3imo7p3h0s8yO
	xgiWuICpirHFq6F7bhaUfK+CI4mhAILSPPLr04RqAhX1/bAO2PaH5Mi6CsrjtshlVvKPlAlSC0Y
	wqkBKnfBGms0EX5eID9Vxyzn1KOiJfgLW0pCdBifzTPcUn3aK7Pcasn6MtjLGlgZfMsOFnZZwXa
	TGF7KacEmeKRXvHORyc5oKPIuQr99rMrDFBy9P0Cth6l5cbR6w==
X-Received: by 2002:a05:6214:5284:b0:924:3054:ed3e with SMTP id 6a1803df08f44-9249fba1c6fmr275330646d6.1.1798285924956;
        Sat, 26 Dec 2026 03:52:04 -0800 (PST)
Received: from [172.17.0.2] (ec2-3-41-210-69.compute-1.amazonaws.com. [3.41.210.69])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9246eb40b69sm180773216d6.0.2026.12.26.03.52.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 03:52:04 -0800 (PST)
Message-ID: <6b2faa64.2a8138a3.328424.a5be@mx.google.com>
Date: Sat, 26 Dec 2026 03:52:04 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============3277641234194004445=="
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
Subject: RE: [v2] Bluetooth: hci_sync: Fix missing random address of set 0x00
In-Reply-To: <20261226090907.2693458-1-rolandschober1968@gmail.com>
References: <20261226090907.2693458-1-rolandschober1968@gmail.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============3277641234194004445==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1254142/

---Test result---

Test Summary:
CheckPatch                    FAIL      0.90 seconds
VerifyFixes                   PASS      0.11 seconds
VerifySignedoff               PASS      0.11 seconds
GitLint                       PASS      0.29 seconds
SubjectPrefix                 PASS      0.11 seconds
BuildKernel                   PASS      20.55 seconds
CheckAllWarning               PASS      23.44 seconds
CheckSparse                   WARNING   24.72 seconds
BuildKernel32                 PASS      20.60 seconds
CheckKernelLLVM               PASS      22.32 seconds
TestRunnerSetup               PASS      488.00 seconds
TestRunner_l2cap-tester       PASS      14.43 seconds
TestRunner_iso-tester         PASS      11.81 seconds
TestRunner_bnep-tester        PASS      3.20 seconds
TestRunner_mgmt-tester        PASS      84.58 seconds
TestRunner_rfcomm-tester      PASS      4.47 seconds
TestRunner_sco-tester         PASS      5.45 seconds
TestRunner_ioctl-tester       PASS      4.52 seconds
TestRunner_mesh-tester        PASS      4.48 seconds
TestRunner_smp-tester         PASS      4.34 seconds
TestRunner_userchan-tester    PASS      3.23 seconds
TestRunner_6lowpan-tester     PASS      4.39 seconds
IncrementalBuild              PASS      20.07 seconds

Details
##############################
Test: CheckPatch - FAIL
Desc: Run checkpatch.pl script
Output:
[v2] Bluetooth: hci_sync: Fix missing random address of set 0x00
WARNING: Non-standard signature: Assisted-by:
#145: 
Assisted-by: Claude:claude-fable-5-2

ERROR: Unrecognized email address: 'Claude:claude-fable-5-2'
#145: 
Assisted-by: Claude:claude-fable-5-2

total: 1 errors, 1 warnings, 0 checks, 138 lines checked

NOTE: For some of the reported defects, checkpatch may be able to
      mechanically convert to the typical style using --fix or --fix-inplace.

/home/runner/work/bluetooth-next/bluetooth-next/src/patch/15127014.patch has style problems, please review.

NOTE: Ignored message types: UNKNOWN_COMMIT_ID

NOTE: If any of the errors are false positives, please report
      them to the maintainer, see CHECKPATCH in MAINTAINERS.


##############################
Test: CheckSparse - WARNING
Desc: Run sparse tool with linux kernel
Output:
net/bluetooth/hci_event.c: note: in included file (through include/net/bluetooth/hci_core.h):


https://github.com/bluez/bluetooth-next/pull/1451

---
Regards,
Linux Bluetooth


--===============3277641234194004445==--
