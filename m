Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796056441;
	b=24SpkLfL31TnimbwsweO1cHJUVewSAUhdduPM/TyGSiNqOwxZWeLJYk4SwjgQpW5J4Fx
	 1bEeUmO013HFmq3Y77iBR7FJ5tIxhwA5ja21Y85v8Y/Jx+o0KCKNAfBkXtB0m48rkbonj
	 uRoeNEFtCxwDoSgDg3iu5ag6ER9q910Ben6GvDUAGIDXzs2x4JPRX0md8cd1b6qGY3erg
	 jhfymqTPgAt7qf0kX9IF18o3JuaCFqAc6Nsb6Qzwa1/gWqPiRiNr2M3iifWcHbuHnXTfT
	 YdroVxNU7AYed2yD3E7MK1cBhd1EaCU4yvQSnHRLOiURDhOFLCp5648OnrUauqXSzOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796056441;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=v/uBYiPTI2h/+S96SA+L1tixUvuVMnjUEDkHpZP9FHU=;
	b=pKIs5+k2pz8gwb9IruF43Z1DM6tyX+akzZMVKQzHropK0OaBgLyixAmnGl03DA4mCL1L
	 5cGLHmtPTUBL5oDnOfLJkUzAhkpr/7r3COAawDkQlHPamevvGc76WRvOLjmGQbok0d7kU
	 aSgDU8jggSalolnOB+IMC8Ci7S5VJdqZgNPeEmAOZ4aP+0L8Lq476IZhNOurOs3K7yISp
	 cRC70+whInaeLAkIg5NaqwKCefn2U3IP1z9z9N3eFZSimiggfzdRMDlyl2lNah3/0841Z
	 oYnth4kaeiVAkwuBQj+o7z7V2qiPmtKzTbAXpQoKYPCboH1sPMWuFfqT7GC1qqiA1sw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vqMIKH7H;
	arc=none smtp.remote-ip=209.85.210.54
Received: from mail-ot1-f54.google.com (mail-ot1-f54.google.com [209.85.210.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3780E606A31C
	for <linux-bluetooth@vger.kernel.org>; Mon, 30 Nov 2026 16:34:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3780E606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vqMIKH7H
Received: by mail-ot1-f54.google.com with SMTP id 46e09a7af769-862a5b64755so5907814a34.2
        for <linux-bluetooth@vger.kernel.org>; Mon, 30 Nov 2026 08:34:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796056440; x=1796661240; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=v/uBYiPTI2h/+S96SA+L1tixUvuVMnjUEDkHpZP9FHU=;
        b=vqMIKH7HJcmDd5gW8tMicYjO86vrDlH23HKKaRyC9zqzww9V8TRFUal742s1fjO0ZZ
         WtBrYtSYdpKudvBdCItUfnyiHgwnGXf1A7FsU5eHn5DbHndXYsf32XyUsPJKyQLJBv5l
         vRTckXyAF/Pbqaz1BtEGA38P8KP23cyc3ebree9C5CsOfjFTezMOkp/B8IwZRLszktaZ
         6KcAHcM80XQVdjlX5K6ymHHLMx3CM1894CYsSw81o/DNNuhXwr/C2VWwe7Doz2gohDMQ
         Nt77Bnrd2CeuMcwwk/RfRtN/mbbMja6UAXE3PSxWjRnmfIiI+PnY1x/NOpN1zsoig3lB
         riBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796056440; x=1796661240;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=v/uBYiPTI2h/+S96SA+L1tixUvuVMnjUEDkHpZP9FHU=;
        b=pZ3NBeGPFo4fhD9lwBmfm2h/XsYJvwGko19BGfPEciIf6k1ezT24vxAwpyMuMex3g+
         eZIwN4l16Zr2xFzd6yPyVgtpgb6a/qa4nW/idXm57dw5cPNyOMJkfAwuscVScVVMjkuO
         Ddqku2HCxFRUwOEFXlEJrv0XqyGuC+vopZUlTaAi9G7W6WPLgXPp2jG2DQjodCIP+D9m
         MUsj3lYh4ZSkBvP96971xRxjoMMtOUaC0cAxBEWMxXzRWOEtbRqYKWq8/gJmO2y77Fse
         hWBqmwpjkuAaBz5/T3d+NGe8JyBjd5MLqrMt+S/SuMpDML1Qsv4la7pjyjdJaM9LRiYS
         hF0Q==
X-Gm-Message-State: APuU4Z/qxKuhl3cjrRsYcPC3n8kpZLQIG7psgSSl2/KX1B2gwRn3boYX
	5i9mOSXdVuzWVetJo4q8GzviXQuW1Iti/TPJMJ7C60YAi3Jthuivwaxjz/Zolw==
X-Gm-Gg: AZFdTZfyKmjdbrDYz6CBNwvhKQhsf2m7o4GJ5Z4xfXLgbungdLItX9uh1X5gPfaSE8q
	bDBfak2XBj9t1ElAudsVMbWux+GCtUx2p40mKeycCrUbhpyBZFm9tUYbYRnyHJ/cWOlr5raJy1y
	idDGvwwW0wia9xYfMb52FYm8+g1r1+hTr/Bbitf3E09H23vEFSfVICVH/+NL397DE2SZm0VGOAC
	QFywp2HOOX6leN/PffHEqG1hPzt8MMICglGrzxiSG3VupBPywgPcR+UyiLVTxBRcXSKViIHG8gD
	aWXkGlOVNcrao3XyEXFhLvNarhG4Ux2cGyifPK4ZoWLtDZFXPFWXWjObqEG+eoNynx0+4N/Qaal
	LmQGFhEpnvcQ//V/2W6pJmj238ad22KANNPQpmQT6mTPrqeRsR29GGZMLDi75piXoi4tFMTspyL
	H/ELNuybNu2vLAs9rcpfHusG2m9W6JUDt1e9nc87dSu5ZU2Oumob7tXDJgRiwydwNkqbc6vTFVF
	PnHr2Lypy87iNlyDBi8t7fl0mGFMJuL+vEGtkZtc26anCIP3lCYOpJur3sIfZJ6BLzlOTMXCENT
	PMx2mgmZTA==
X-Received: by 2002:a05:6820:4088:b0:70b:9856:79 with SMTP id 006d021491bc7-71b39528be0mr23462725eaf.15.1796056440036;
        Mon, 30 Nov 2026 08:34:00 -0800 (PST)
Received: from [172.17.0.2] ([20.221.68.249])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71b6b680b66sm15958330eaf.9.2026.11.30.08.33.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 08:33:59 -0800 (PST)
Message-ID: <6b0da577.b25cc878.3be93b.67e7@mx.google.com>
Date: Mon, 30 Nov 2026 08:33:59 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============5098714203474872013=="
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
To: linux-bluetooth@vger.kernel.org, luob87709@gmail.com
Subject: RE: Bluetooth: 6lowpan: fix netdev teardown UAF and registration rollback GPF
In-Reply-To: <20261130102854.1553-2-luob87709@gmail.com>
References: <20261130102854.1553-2-luob87709@gmail.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============5098714203474872013==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1226598/

---Test result---

Test Summary:
CheckPatch                    PASS      1.42 seconds
VerifyFixes                   PASS      0.10 seconds
VerifySignedoff               PASS      0.10 seconds
GitLint                       FAIL      0.57 seconds
SubjectPrefix                 PASS      0.18 seconds
BuildKernel                   PASS      31.31 seconds
CheckAllWarning               PASS      34.66 seconds
CheckSparse                   PASS      37.29 seconds
BuildKernel32                 PASS      31.01 seconds
CheckKernelLLVM               PASS      34.31 seconds
TestRunnerSetup               PASS      740.70 seconds
TestRunner_6lowpan-tester     PASS      5.45 seconds
IncrementalBuild              PASS      30.61 seconds

Details
##############################
Test: GitLint - FAIL
Desc: Run gitlint
Output:
[1/2] Bluetooth: 6lowpan: publish netdev after registration in setup_netdev()

23: B1 Line exceeds max length (103>80): "Signed-off-by: Bin Luo (University of Electronic Science and Technology of China) <luob87709@gmail.com>"
[2/2] Bluetooth: 6lowpan: unlink closing device and protect RCU lookups

46: B1 Line exceeds max length (103>80): "Signed-off-by: Bin Luo (University of Electronic Science and Technology of China) <luob87709@gmail.com>"


https://github.com/bluez/bluetooth-next/pull/1253

---
Regards,
Linux Bluetooth


--===============5098714203474872013==--
