Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797872891;
	b=eWD8/nNzx8CS/XF7pIuVpvjJctbMfSbb0+4WwWF37VDgKItpKAwl0cTS5K40xL73GwVq
	 DiIRS9GcAinSoOLV5hjvleUXuCvFagj5q2AxysPyAhvTz4k4egKTLuPzOHQ/hAnPy1zYP
	 0vbvFwDHyCDvGWymC2qcNUm7/I80agQfw+jc8kjr6ZAfsuEcoTylCqSmF4PzVgKceRz3u
	 7nJX7HD8SMXyERJ1PPo82AoCF/o5Ajz6tbsaCZzEqT/srzX/eXkFLItQTR81J24zgBB/7
	 whveJy4xygzfxMvZHTO/JFTokhXfmJ1O/C0udbOBwgF8XqKu/JYST8l1HMu35MEPVVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797872891;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=MAoOKnoH3ZvuWNGJ5mMDDpRy8F+g2GClyBVR55Oprss=;
	b=bMsiPdlmicM2AK6tg0+egcvJTz3zt7mqmwpWqs+zDvudHS19QFXWDDhkgJEdChZ60LUZ
	 Bxy6PNBlE2Gq7ahNCCLWnISAvU8pZCvXfTGpHXt7ZS+HVwq+2PT7qUKFumdykJITa3Ash
	 Atp24ecLnrHC1gxlHDAkSvv0d7DEPHt6L4crAbOTr5o/1QX2xx/f/A2ZYQnobkGd0ZONg
	 6AZJqmORD75iXKNTQSsShKu7oyHF79MPDLazJj4Gp5rm2/p33kkcueXo7PCESDOBJahCB
	 cybcGc/hmC7OQgcmVHWip9CAIR3D4d4OrBZ2RiSdAnMvNGDy3GVz5Uzm0KHtAq5THpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KFdMXYXf;
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78E9F606A31A
	for <linux-bluetooth@vger.kernel.org>; Mon, 21 Dec 2026 17:08:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78E9F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KFdMXYXf
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f738ca2c22so6097895ad.2
        for <linux-bluetooth@vger.kernel.org>; Mon, 21 Dec 2026 09:08:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797872891; x=1798477691; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=MAoOKnoH3ZvuWNGJ5mMDDpRy8F+g2GClyBVR55Oprss=;
        b=KFdMXYXfOPsj0Fs1s4v0lcyFyvlhMonTt78FmBlPHW946v1POY+rGyMdyotyn4loCC
         a1pJKVLsSJb+mcwsZje1qBm8jQ6tFBFhvWdQFOkX67z85O3UoTfW9bAjMoNDUPi90QLa
         YhqYtvo7hpYq9z0WO6gQ4VXupxzqSF+8oy+e4suyfUbIyzDyjvZkWB50Mf88y4tFdTMP
         3X0IvR17itgG+yc+SkG4o2cklmjxvVti6ml9oAUglaSEp84GGaviPori2ZSYUf2mDvrS
         8TgIYXsE5n2Dw0Ik9IUIAjdvKoQXaspPIF8qUUfgm+K82WBJZkSJZIsZXXJjZfA6yQZG
         T+LA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797872891; x=1798477691;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=MAoOKnoH3ZvuWNGJ5mMDDpRy8F+g2GClyBVR55Oprss=;
        b=DHQiNzZZJs0eZr/C8i33BOCCh9Mb/ssJCvfgI/GZ5SycXP3cUj+J1yBK6im01iZgCP
         edgBNBBcmbeY0XRRglnVye5/xQLHGr1hcMrCHC9HbPAKQPYr7Ge+zHXNsoa4dsEpyiBW
         8WTREifR7hx9V9dkaf/OKxWBYS+g1ERUtG2tfAq7mB/oINBBVEpqy/u8wGRdZjSVhR2k
         erff8+yxYvgdzqhRDt57r5GDY7bKHocAD3WlnuF6lRRT4xGgRbEiMBDwTCAZO/uXPE5K
         zE2z3Elc3bFba/0T8VtgznD7xocij/SaPkm2gfFWuo8odLO6QBlEpv8hvpdeWpBdqbyN
         QRvA==
X-Gm-Message-State: AB4q+uGTdHodrePxkFj2x5q13ixEJnDhvyy42Ch5Y0eGMptPn+0qIZxa
	elftohpLvijV5HGDZT6TiBZE35Ltcl570lLmZNN2OWpErZVr+WtsBhrm79EbGTES
X-Gm-Gg: AZFdTZfXEymOHotC2DSQRRCNYr2+irh8Elkl47zhHU28CVBQJCmV4ESlPIaREeCj/fq
	7xBZm8s8/G/tNDK6FkovVxILY6W7GRh1mLeTGc8DI00PVR4uUI9XiTSMssBeFYEKzMgrb79pck2
	bjHLbsFgCY9Fsd1zOYNG1TtN4Yz+7oyLbfEv9B+uHOc/riS0Fgbnwg6ktwKVY1ma6J5E8sfWhID
	aYtjvwdnOvzyqIpQIcOccdBjBBUHH3bbvgK3xehzkTEWyQeiBqiBpBv/H6WUrFEi5SVht+3pk5g
	AVd2IM+Fo7AWhGyo1oymRHelWdbYmgBfc7GgOyp4Pfnu3htwE+kX8zKzBIq4tuYzdTUnAe0CaZT
	zLoGx736j3+BMlsO1J87zxTWh05gA2wcZ7Xlfi8hVPhbc5npWGYXIkOcUKFjhs+thOCKCYDAYGj
	u7RB+FOSNH4jzZqckWq0BSpQDKsj8GwhFSIR6mXGpB1gtpZxVTIlwsMEt4BHBOVuBB0Wfzf4gyO
	cDPhpmSI0iyzkCLUbTdq+W6ILtSTfHF7excU7Jfscuon+g8forx94MMRCif7fuCpu1SYYpCnUSR
	g4kY140=
X-Received: by 2002:a17:902:ce87:b0:2ed:1ef3:9ec with SMTP id d9443c01a7336-2f58cca1b45mr66811485ad.14.1797872890732;
        Mon, 21 Dec 2026 09:08:10 -0800 (PST)
Received: from [172.17.0.2] ([20.29.222.92])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f7165f8cd7sm36137285ad.53.2026.12.21.09.08.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 09:08:10 -0800 (PST)
Message-ID: <6b295cfa.208c5f16.276e86.fc39@mx.google.com>
Date: Mon, 21 Dec 2026 09:08:10 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============4725175665014596296=="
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
To: linux-bluetooth@vger.kernel.org, padminikm@chromium.org
Subject: RE: Bluetooth: btmtksdio: fix UAF in btmtksdio_probe() error path
In-Reply-To: <20261221120649.1263452-1-padminikm@chromium.org>
References: <20261221120649.1263452-1-padminikm@chromium.org>
Reply-To: linux-bluetooth@vger.kernel.org

--===============4725175665014596296==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1250247/

---Test result---

Test Summary:
CheckPatch                    PASS      0.57 seconds
VerifyFixes                   PASS      0.07 seconds
VerifySignedoff               PASS      0.06 seconds
GitLint                       PASS      0.22 seconds
SubjectPrefix                 PASS      0.06 seconds
BuildKernel                   PASS      29.21 seconds
CheckAllWarning               PASS      33.63 seconds
CheckSparse                   PASS      35.56 seconds
BuildKernel32                 PASS      29.03 seconds
CheckKernelLLVM               PASS      31.20 seconds
TestRunnerSetup               PASS      690.68 seconds
IncrementalBuild              PASS      27.42 seconds



https://github.com/bluez/bluetooth-next/pull/1426

---
Regards,
Linux Bluetooth


--===============4725175665014596296==--
