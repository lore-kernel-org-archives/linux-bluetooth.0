Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798450543;
	b=RXRs0nhtSuuLzv1zEYWoFgJNsT0a7yGbcFmCUZU9wMk4Zdqyg/eIdzvMEBRHPsm+9r0E
	 r44F5D8JI5nrNNyYUakh/PGlWYDIAXMJ3XrM3+qVFNInJAfsKV9jtonpQsBZ2RnaQdNSZ
	 Vo/esHD9CKEwGxZFCHqVyUVh2CQiIeJgx6Zh+5J5+GD5EIeC66cUl1ubdjdnZtlv5Eaym
	 fWg+7T1ELYNp37++Z3NyO/OxQOcTiYEWOPP5+zuUKDIuRqWffCqgtn3MYP1Kwdralm2yl
	 w+if2HK1hltEBzDWJnua4sVe30XRV3pfj7T4fj83DensH3HglErQDCVWHaRjJSqkj/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798450543;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=YXhhuMtwDCUyWeOUsOQh+huPXP+4YlLBdAFE3GfouiA=;
	b=y3nRHBXd4XVxRM+ahUr4rhFS1nLx6Sxr0YYTdu2SPokmZxxAItosjo+7s9yuPw4HwsUN
	 8llgRG/LeeQmE8Pa6ZBN0UqePF3iP5Jt57OpUMloKnCVxTG2GcWpK2lIp7cqq+FNJxRD4
	 ag0e7m7QvD5l3N5NPBD9y+KpjuWLScWnH5VCdTNwcpg39KJRYbBGP8OKLrzFix+W+DPLq
	 kWQQPDha/Uis5wT8o8ua5j24E7Vden+BKbNdD/2lE++qGEaKrBaFFnV3tPXqI0UFR/WtD
	 FLPBPZPg3VJXj/0te30moRwEAUm98+HndW1ZM4l3A7lRpqRGd/7j7b7gjKldMBtWahQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UN6LeUzW;
	arc=none smtp.remote-ip=209.85.161.54
Received: from mail-oo1-f54.google.com (mail-oo1-f54.google.com [209.85.161.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A973606A31F
	for <linux-bluetooth@vger.kernel.org>; Mon, 28 Dec 2026 09:35:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A973606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UN6LeUzW
Received: by mail-oo1-f54.google.com with SMTP id 006d021491bc7-720bbdbdbfbso2698623eaf.3
        for <linux-bluetooth@vger.kernel.org>; Mon, 28 Dec 2026 01:35:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798450541; x=1799055341; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=YXhhuMtwDCUyWeOUsOQh+huPXP+4YlLBdAFE3GfouiA=;
        b=UN6LeUzW5WbuLGuSeJxW8kY+TV5NyoSHRPpt9QItbX4VIdU23GtM0txiI/FpRakHaX
         X+jB4OQtFRj8XAe22XGI8jCRp5MBoHb+N5MWUCtZlRu7xhz/ejU+jDed4PPuqEPX6zRL
         OyXMFOEqCyt8EFYxEjVTLMegZVzrl/WoDfj583VFnUApCTJHbj2puUZaVEW+gnR0rCyg
         YPPKnEcE9WBvHM6o5G9W3k+T1CEsGwJIKNGYenV86VnZFKuucxMHKOTqbkQwgMB9L8nk
         oVTA2dOjlAOjio+KBPSBDcDmGrWlSNgOQq8ZXiL2fchEfU6QuTRMVdBVlAJ6N/x5g9bQ
         VprA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798450541; x=1799055341;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=YXhhuMtwDCUyWeOUsOQh+huPXP+4YlLBdAFE3GfouiA=;
        b=bsiPhadRnBT9XsvXUA8By3R3Wh2DDKzINTkPzJLaLjnemz7pcLEFNXDE+9k0fjaBlj
         mXpC+q9r2oXa+xdjd98s4+BLTi20Cv3u25JBkdHwxaIdvdQjumd0FkyWUPMkoE1H7I6z
         /zZkCGbLFNoqRAC68+1EmaKJMDT52NXsqBK+kuCIQLpS8DvZcXogWDSLP0r/9sz6vzNs
         QVFJahIphbI1VZZkAsYOlVPovkWNseERQb6GJ71iymBcrPM/9zmv07812mnT2hlP71Pp
         pbwlVH6bAtj5TZJd+4U/yumWJp99DFcK4iE38FXJ4BF3w/el1i0V9uMQ26ciGN0z7Ioq
         4OdQ==
X-Gm-Message-State: AB4q+uEHXg/ShgiH1pdBa/CvV3iYfI8Nv/shvaoTvzvYgp18NrtcLJje
	zi9tCy5rv0+ihqsmzD42+hxq/FeGSh2goUFb23B7eCFp1zq0ZrNT9xnyqnVNVg==
X-Gm-Gg: AZFdTZdhD32MtAkiVxOCFdWV2dVsZhrkiMIp1CH8evnthuAybzDz0tbVcv8fZUm6pX0
	SNwudUoG+TzYx99U6NDzNB/w6v34VQ/OS8I0byKzbWPMQQnnE68dHv4BT9HjZV5gpN3FcITap8k
	Wz5fEL8vukNIXEp/u2TXfYnhc6aJ/HdoBaSXqhZxEp+W/IwR5Bdz0MDceSGc2aBcdsSHtSl/ew8
	Hpc6SOUbS19D47KuuQ8M5etjzHrHDVkbf764blKN9mYV56+AUuGHwOM/6ouF5JczZEYr7wBlR+H
	GkNrWrWRiyeUeossxcdGjLFWBfINe+GDmO2jY7vOiLbGGWcOyttfbewuLNrNoVzHkDjNqb2GO//
	QpriJ4cQ54TxzXneD7LFDZmLn61VURSHk6rKRrLOUZXrMniaQyXip7OxOc4CcPc4VEA4Jk5PW1K
	UN9p3Lu1QYWUr4TQ4NNngZC/3f0/zg4GFM+kPxk0g4ayZJGO9y8X54Un6dZfWnboTNfhqdSDRXX
	sz5oEE40RLQWwT8dZqptxN/sPZWoxOaApby7pK3Xlta40gVuGnnzxL9Fxy0/x5sxvq5QnfaU92J
	X4D9urhqOww=
X-Received: by 2002:a05:6820:60c:b0:725:7679:a4e7 with SMTP id 006d021491bc7-73abcd62ab6mr15578100eaf.9.1798450541589;
        Mon, 28 Dec 2026 01:35:41 -0800 (PST)
Received: from [172.17.0.2] ([135.232.224.120])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-72e6ba05220sm22480959eaf.14.2026.12.28.01.35.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 01:35:41 -0800 (PST)
Message-ID: <6b322d6d.3940b73f.56fab.c122@mx.google.com>
Date: Mon, 28 Dec 2026 01:35:41 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============2057626939248851856=="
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
To: linux-bluetooth@vger.kernel.org, zijun.hu@oss.qualcomm.com
Subject: RE: Bluetooth: btusb_qcom: Use driver-local devcoredump
In-Reply-To: <20261227-btusb_memdump-v1-1-52cb5329ed32@oss.qualcomm.com>
References: <20261227-btusb_memdump-v1-1-52cb5329ed32@oss.qualcomm.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============2057626939248851856==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1255048/

---Test result---

Test Summary:
CheckPatch                    PASS      1.90 seconds
VerifyFixes                   PASS      0.12 seconds
VerifySignedoff               PASS      0.12 seconds
GitLint                       PASS      0.64 seconds
SubjectPrefix                 PASS      0.22 seconds
BuildKernel                   PASS      29.74 seconds
CheckAllWarning               PASS      34.54 seconds
CheckSparse                   PASS      36.42 seconds
BuildKernel32                 PASS      29.89 seconds
CheckKernelLLVM               PASS      32.68 seconds
TestRunnerSetup               PASS      700.27 seconds
IncrementalBuild              PASS      30.20 seconds



https://github.com/bluez/bluetooth-next/pull/1460

---
Regards,
Linux Bluetooth


--===============2057626939248851856==--
