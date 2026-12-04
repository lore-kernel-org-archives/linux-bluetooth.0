Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796422584;
	b=tM60GKzRoqT+qHqJKAjd5YtG1g0KOYlQsAEBUdsAg37BbIuIFsYZBOOhXYZ+jCI4ZHgo
	 3/+qscPfw2iEITDvXI0WyZhFs1sh9N5gla4koG32dhWXEgFuKcP4wp7GkR5bEEgRo+aTg
	 MU2G5xVHXkjrhYpUmcpbbMjT57lj1NglULc0n+rH/oS4NZYbCMe00UjDl1ZIrAM9PWAc5
	 GHpNybjvbzFSN0vRIXLUYiqh1+OggJc/ITcQDKm5l1hH9sieTcLp6puhMYTzj6gENFXkZ
	 onlMPt9K74330oCPAdu3RYhUaqwcdQqGN7Bxr/Ph5jnfUdTsNcZRBPCkAEuy/6O15sA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796422584;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=WRwkKinEhmNx5/sYAoGfD+n9kZ5mQltrsb17KqMkVMM=;
	b=DyL8qLOPiUM7/PUDUEmHUKKN8Xyei7/iRdaJtioxnGIizmxyXQX3VnxsgxG1b5Ih+lPm
	 8mctEZfZxl4zbVkMwHIeSQc2cnjXj9wr8C6vSXJNZzAuSW0zCMplSHT1gv4WhQOzVk77j
	 tECu1jCFSeRpMefRGEMxbRgHy0rvKSGhTzWLGv+vWxgwFNLI33irXa0+aqX8E6/l/pBp5
	 Ziao28l4kDG5kfwcvqHAquFJ9/Bu1jeUOFkZeIWufSE2osfWlll9z4YMz1lDtkGxj9SXn
	 eR2Y5j4kuttw7EI2vbP+2rkFAVdW3UG4hD2a93+2XlIW3c7LGf4O3Pg/OiwiftzW2xQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lH3v9aF9;
	arc=none smtp.remote-ip=209.85.167.180
Received: from mail-oi1-f180.google.com (mail-oi1-f180.google.com [209.85.167.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C083606A322
	for <linux-bluetooth@vger.kernel.org>; Fri,  4 Dec 2026 22:16:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C083606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lH3v9aF9
Received: by mail-oi1-f180.google.com with SMTP id 5614622812f47-53ec9237600so701731b6e.3
        for <linux-bluetooth@vger.kernel.org>; Fri, 04 Dec 2026 14:16:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796422583; x=1797027383; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=WRwkKinEhmNx5/sYAoGfD+n9kZ5mQltrsb17KqMkVMM=;
        b=lH3v9aF9BvpWfxPInLT+a1++ZnzZDpKtwLUCFeVJMedxbDW3lxB+fp5bpUTTByOhby
         +oABxL81lQaNeXSKgWsdjVukNrWS7rzCChWp7LqHJaAv0WaVgpHJ0HykmMFxH3xEJveC
         w3nN89m8Kj65PmhD2Mrb92GS/bAruc45XFnebDvnwk8NmwWbObCGV6k+UK7b7I2g24wj
         MT+98MAQ3Jna/QqL0ALW6Lp0dQ/yflVdUlC9Mfx27Th0BGvxUweqQE3dd6/3USawM37B
         jPfCzdHljwCUeO/eG1jxmWrfAHfV31IxYjERF1GoTgX0H4+DVvDyxhEET2ojRZWkCu9G
         ieiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796422583; x=1797027383;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=WRwkKinEhmNx5/sYAoGfD+n9kZ5mQltrsb17KqMkVMM=;
        b=J0PuZz5z43kUGmNNMJAsLpfclfyuSIoRm/yxp2vc40fEXCqnn1uBJLtDvjHfGmMoQM
         Psf9zB9FoyYEyo4ommBG6B2LrG7wZjILXB9nc5LoCd512z1H9oA8tOKAw5XMETG3bgsV
         YCzXt0BDtQlFv+iI0aoeZUkuUK1PUA57bZlbZ1k8QWvItykVFj/txFuOcd7gJ2f71jLO
         IVnR4+RslOlEq6XlDcn9VA8+QabjldOU8mgwVTefsvuJwBFo2kjz1xoQqyV87KoPJkxg
         sErnjI41TN+izi8wtDrkKF/Qsp3T4RLR0EFc9QcEG/5mhpDOiNJBGx3I6mT2BYvcC4Vm
         Ctsg==
X-Gm-Message-State: APuU4Z9E6wyHBNQ7xoWZGjru6254fakxe8omJLsNU2K8AXe/jOS4KnHe
	xkBOBTowI3spCIKHPMVokT+quUr7XREEdUGeNVHhxlSQ5bPrYrxtdo3PYWzElw==
X-Gm-Gg: AZFdTZcgO8fach9SjtXYZHqA96FIj8Mg71DjsIRvHf/nm8TQOryRtYX/Sa27b41c7Pk
	bkIF+a+UuZi3d3Zh2l+DSHsoHO/Nkpc15beVF3FhTxcvS4gD+TE9f2wLPC5tcWKh/gYttx8wzce
	krXdcucXALFJLgltVySRRFG8uUM8ZEuiTN7h7JQrCvApc7vPGcj+6CvoPOYyO3E6umQeMlOLbJc
	r1/Q7EcB7zgOX8+c+PvFN+ybi85uCyyLcFR0N9iSTnQyNKf/OyivDxhk/sGmYI9ZXHXkoNFLwBt
	BT0leSVQzbHKuQbi2bdLiB4LrjO8rUWcMk8rZUHRYniFNzpbIw5pVHE08TgrMOR2nD2XWbVBTxn
	uvABnUdCqf1EzfbVfZdQljiKO9M3JxyKVXnv7xsUZle1e6aTlgqtCIghq6n2J0x/N7D2TUWA7n4
	DmSS7OOayn0fNUeWS9F+3y0D1i+2XEqThKnIGc24GqPLoXTeR+ks7F2eYyk5ihnb09jol1B8xD2
	NE6Tq5FjrFlaU4YwVISmqQjBBbaSeCVXaAVktje7tMvDDOwV/jYNK9Jio3h/Q/uT0q3xbHdizxn
	7Purfssc
X-Received: by 2002:a05:6808:11d0:b0:4f5:e12:b47c with SMTP id 5614622812f47-57f207d1fa2mr2798759b6e.48.1796422583212;
        Fri, 04 Dec 2026 14:16:23 -0800 (PST)
Received: from [172.17.0.2] ([132.196.62.65])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57f1f758f48sm2461604b6e.17.2026.12.04.14.16.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 14:16:22 -0800 (PST)
Message-ID: <6b133bb6.7e650fc9.11cb3b.6309@mx.google.com>
Date: Fri, 04 Dec 2026 14:16:22 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============0519592312402534048=="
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
To: linux-bluetooth@vger.kernel.org, praneethb2002@gmail.com
Subject: RE: [1/2] Bluetooth: btusb: Use a PM reference during QCA memory dumps
In-Reply-To: <20261204185017.1687516-1-praneethb2002@gmail.com>
References: <20261204185017.1687516-1-praneethb2002@gmail.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============0519592312402534048==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1232338/

---Test result---

Test Summary:
CheckPatch                    PASS      1.24 seconds
VerifyFixes                   PASS      0.10 seconds
VerifySignedoff               PASS      0.10 seconds
GitLint                       FAIL      0.53 seconds
SubjectPrefix                 PASS      0.19 seconds
BuildKernel                   PASS      21.72 seconds
CheckAllWarning               PASS      26.49 seconds
CheckSparse                   PASS      27.43 seconds
BuildKernel32                 PASS      22.30 seconds
CheckKernelLLVM               PASS      21.92 seconds
TestRunnerSetup               PASS      498.85 seconds
IncrementalBuild              PASS      23.07 seconds

Details
##############################
Test: GitLint - FAIL
Desc: Run gitlint
Output:
[1/2] Bluetooth: btusb: Use a PM reference during QCA memory dumps

38: B2 Line has trailing whitespace: "    "
[2/2] Bluetooth: btusb: mediatek: Use a PM reference when the firmware dumps

35: B2 Line has trailing whitespace: "    "


https://github.com/bluez/bluetooth-next/pull/1290

---
Regards,
Linux Bluetooth


--===============0519592312402534048==--
