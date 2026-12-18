Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797638134;
	b=yLWdRcCwYRJyPvoZHx1eV6P/Ql4nXlr2KuxkR5bILjzknC1wg4ALoTOxwPwe5/YbN1p0
	 QIOq6rmj1/R6ZStzHKhidptV0Acuz9u9vhLbPqsFcU5lPYurRwrT+sN24o0OxwPiS2wxR
	 iMBAb/wraub5rkRrReo9a/8+dYC2DO+g7CVHkGqZ8TAdLoVRqomYr3d9OJj7K7J/Khp58
	 aTeEs6XMNjCXDwnIamo+++BE8XMSrotSdgWnS0vXW4JPHubO7/gLikXZuzIG9XPjqlzBy
	 6uiC7MdmbY51ZJb+kzlSqW5ZTxhJh6ROFBo1DhTj/RTlVJSC5WJzwoRVea2WdCGwHWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797638134;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=JVyov2x7sazr1XLU0d2fnU2iuAYBx6k61CVFLZGtS00=;
	b=n6V0Rr2TzHeGYeXGlD9JDjIMOEgW55hNWNlMcoojP54C6DhkIdqGLDBLRU7sQQutq7wm
	 ClFJU3nkcJcAmMAkRSVyZ1yrgiOZdxDUF3vPfMRSFXDhTCGlAJHJfyAoi/6CUogwF1uFk
	 p2cjW2RHa6lJ7QR2fFL5OCH9LcYryMWxe6+yyHfXOeFCtHuWCl06p1gZCV2cqfzrTXks3
	 YQn+4/Kgx3TywuZakd9cXl5EmHRfJtlVD3u5NEUC9u23zvuwJMDVACjSZXwlMuNvelBzj
	 6ZBUjRMRCW1CQ+fYxfpKaolD3SNY9a/LnPEQBHcRc0lGcqSTOtIjYk+w0YJYEhJ6kBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="EOYA/meo";
	arc=none smtp.remote-ip=209.85.160.179
Received: from mail-qt1-f179.google.com (mail-qt1-f179.google.com [209.85.160.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7B49606A32D
	for <linux-bluetooth@vger.kernel.org>; Fri, 18 Dec 2026 23:55:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7B49606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EOYA/meo
Received: by mail-qt1-f179.google.com with SMTP id d75a77b69052e-5365d725440so21621551cf.0
        for <linux-bluetooth@vger.kernel.org>; Fri, 18 Dec 2026 15:55:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797638132; x=1798242932; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=JVyov2x7sazr1XLU0d2fnU2iuAYBx6k61CVFLZGtS00=;
        b=EOYA/meoEY4LxX6MNrcUDeJAXYyaFLQBSkvDMZAXWjQ4NM6Hj7tDHzrBPk9p1ejBKL
         9o4w4BWnrjOWaOFPwEw3ObmVkv3m+YdzEfKkxQ6mDg1YpnQ/sOu+hZvQKuBPbqrWY1gw
         YgArUPRyKPlKO6+nNvbxj8lAKxhAaGzpk4alTLIoGYaS5lKs/6WkuCbyynt5+rL1jR/k
         PSG7ACJBL0o9ajfSzsseBAWiO098H8g1Etk5cS+jzqCNR/m4qfUpJuaDKJVorRF70bpg
         RbkKq7UnEW+NJXGWNuzve51Cq2jSt/EMrq/A/opEr3Wv8IyTT0ppmOTFdqzpK3CS2k4+
         FiRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797638132; x=1798242932;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=JVyov2x7sazr1XLU0d2fnU2iuAYBx6k61CVFLZGtS00=;
        b=Ze3fAVnVRzKTvObpKXU48SJkWUPjmB+si9bhLzldV7BU8TrUvJs5BgGuoUKt5q566g
         NBjQKg+XruI77xIIOhqUjY+ymGKtbxQMpBuqz1By0xvg3Fms0B6Hgi3zCsSalAzIXJQf
         kTUbMNpP2VmuOxn9DXihwvIbjfIuEEcrZ5CG9ByPIk++r1JNqZB54xYtTfMgFJHfjhsf
         b7w3DlBUfJNm8z+COL2DVO6SWN/NyxUdezUj2P352M1VKSLnjCT0HoYQH++P5bDU1K3X
         2GHPH81ttcslQMn9HCptJZjqNYtjP3k9wIabjSXTwWS91rKsJsGrIikjKRe7SozofJBU
         htFg==
X-Gm-Message-State: AB4q+uHYrPsW2Ffnl/y2tFxpAz3GbPsNWmEtOGcwOz3ru0eZj/q7s9ER
	/CQI2IGbwpd6Mr+rZ8sCyq6JJywmDyDwQAcF1F0ecuXgNRIYWU2ANuLwT+CLog==
X-Gm-Gg: AZFdTZdspVezbeCPP5lr+4HsIMcZYeVzHXnvkkmVcY8doYQmLuGSOjrQ8dzjS3pCC8W
	89RhefKEH/Pj0XAmq46kGa8crkjHrfSVpdfoXfiEC31Hs6nx7adfen7d+yAXG1vuUa6KibClo5G
	YAuTyqZsBZHHerbHW311MHAp93E8Z1lD5zBryKIf5q6SBuyc7lfDgYel7D4QUnOyod8IOPmfOac
	9k3yDo29bEJL4XmkXXKFfoW2Bpz731QLDa0gAvQUSJDuG/6J7X0RVw9bULOrMMicjkaM0O526MH
	KxZyeJXP9uHP4ONWbeSly01j/oi49SWyS00uMCoWgFrwEWibYwyubGj2+U2upqmcKGDs3euceOW
	soeXDFvmckAqrKaPU5Gqoq36xSU3BwM6qt4LqYnv3U+9bseTO61tEFqRKFwdUISxnj8gKlDYPed
	r82Jpqb/lfARKkGaPhR0bKLPixQKst11dagR6lhauwHOCoPXlS6HmJh1eI1LQxcncIQEhied+1k
	e2FMMmy5h73eKZyEZ62zOmTqxiMw5VjBGU1OpugZ0Sk8DKMFwxmx1JePQ0+Ub1+OPKtaGdYs/Ub
	pqVJiJjAytEwDfDYWKIUSZlvUcBxw9z8EgV5xMqIZjdFHGGYfkDP
X-Received: by 2002:a05:622a:5c06:b0:560:41b6:49e9 with SMTP id d75a77b69052e-5606a6673a4mr2529201cf.42.1797638132607;
        Fri, 18 Dec 2026 15:55:32 -0800 (PST)
Received: from [172.17.0.2] (ec2-3-41-210-117.compute-1.amazonaws.com. [3.41.210.117])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5606a6696c8sm1114931cf.17.2026.12.18.15.55.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 15:55:32 -0800 (PST)
Message-ID: <6b25c7f4.b1c1394e.12c2eb.816c@mx.google.com>
Date: Fri, 18 Dec 2026 15:55:32 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============2224581352746468584=="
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
To: linux-bluetooth@vger.kernel.org, chris.lu@mediatek.com
Subject: RE: Bluetooth: btmtk: Faster firmware download over USB bulk
In-Reply-To: <20261218054527.3459451-2-chris.lu@mediatek.com>
References: <20261218054527.3459451-2-chris.lu@mediatek.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============2224581352746468584==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1247520/

---Test result---

Test Summary:
CheckPatch                    PASS      2.69 seconds
VerifyFixes                   PASS      0.11 seconds
VerifySignedoff               PASS      0.11 seconds
GitLint                       PASS      0.84 seconds
SubjectPrefix                 PASS      0.32 seconds
BuildKernel                   PASS      20.70 seconds
CheckAllWarning               PASS      23.59 seconds
CheckSparse                   PASS      25.45 seconds
BuildKernel32                 PASS      21.15 seconds
CheckKernelLLVM               PASS      21.17 seconds
TestRunnerSetup               PASS      491.32 seconds
IncrementalBuild              PASS      22.99 seconds



https://github.com/bluez/bluetooth-next/pull/1412

---
Regards,
Linux Bluetooth


--===============2224581352746468584==--
