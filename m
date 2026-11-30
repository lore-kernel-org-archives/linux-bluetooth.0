Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796056039;
	b=XIluHxqaaeh/CU1Q0t7yDFa1YXgFT/jUFspm+3ibZg86GO02nAX9RxsQc1/Ia91Me/JQ
	 oT66xhTzdp50HixIEBGnJRpIFo24qrrsW1NfxXuQFUY7fYKgYe1Fm06cDpzJ+Fd67bVtj
	 NNyOPLFhVYBmSqjoQsXAdOHfgMyMiDh4uZ/DBZoFbVaHg4Y2bRQ2HRRRmQrbufjq8yuIW
	 yNRkBSIvkjE7EXRpt/jrL4gmE0b7MGH6m1+noKUwJQkXCEH1TIFruWeTbtDh3rth9T0/O
	 PD7fyuQjFIrGGuxoTQoNbsqaaHLN8eFaRqmdDsi7SllirCJPHXEZo9H/hJYKJQsOohA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796056039;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=OcxcmzYUu2eCnwHQEaiZaNUxMYjd1H+FH52rcwdGxhE=;
	b=SH1nXaX2s+vLGXyX5B78Vqkhyul+fZp1Hea8wY149DHCVwkBk0rzN9s5f6Urlap3Jp8b
	 jtVH6yfDusi1Rqjw94wM7LlSnAEqwGt0UDcIEtxfH6TfhyDQ7s42W4GfLoQ1iJjpC4L/p
	 g12b8+vfmpRVoeFfoGzKACK9V7QzhTxImZAFzVsL9uB1Lo2q9WxV5k9HWgEuA37GjJxjt
	 SS8yKKBW8FEjkCBwvrsScq5prH0A1laynF1LtsTMZ22Hj6GOJIvDmgzY6jMrPUxsZ6QS4
	 nXv52nXHG9RGbARtGGhzbD3QxVMqpxlSfEDTJBATjDQht7NtwnbhxHq8SIAFWweWibA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OdmVjjGm;
	arc=none smtp.remote-ip=209.85.215.171
Received: from mail-pg1-f171.google.com (mail-pg1-f171.google.com [209.85.215.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED185606A320
	for <linux-bluetooth@vger.kernel.org>; Mon, 30 Nov 2026 16:27:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED185606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OdmVjjGm
Received: by mail-pg1-f171.google.com with SMTP id 41be03b00d2f7-cdb1199bfd8so4965837a12.1
        for <linux-bluetooth@vger.kernel.org>; Mon, 30 Nov 2026 08:27:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796056038; x=1796660838; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=OcxcmzYUu2eCnwHQEaiZaNUxMYjd1H+FH52rcwdGxhE=;
        b=OdmVjjGmYpgPC4pOynLiHYPTKzwmjw9QZ3aDJ9orQmFIdHL16uDF+JGfC2QjfUvZuL
         kv/DnAMPDjn0BJ61DbSWUwulDpSwk1/MXPY1Qc65mrGFzpJJ7uqSRaW5uRt/0DKnfu4K
         1N4L3NjyFkitWqSVLvVeJRrM7IOWBczmYWRWBNyBknZcNZBzZc6WwjUblkON+YNv6uXa
         +YWpVF8b857qDRNX3pqCI8OlZgXK9Ne4C2DRqkBozY+eOUqDexOjJ7AkzC0DW1CrDM5n
         g/lbfCa8v/S8JeAgLHpXuxgZGhswrrVdnJMtWRf8vusF62i9m8iwP10IKmX8If9fb39x
         4f/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796056038; x=1796660838;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=OcxcmzYUu2eCnwHQEaiZaNUxMYjd1H+FH52rcwdGxhE=;
        b=rBwWetWohtvkJG1PSSFY8jjIWqt1e2VmY9ALWJlsQkV8xelWiHuMYu2Fnq13P536Ma
         XjMvu37kGcdgceZKyVR+2EACKPdmPgnCPKgG812zMaKkZqxhR2Xa+RMfXi3XGFQ783nb
         3LFbrqDUdEDMqauaePXbxnQ4hw1Il49A+AyUuBNXiyIzW4YEG4flBCAMFe1qctzfy6SS
         fkFTtufuW4Y6++4w0rv7EZDpbHEmnYkKVpIdP8UBs4ByT2wi62ZLI7BsG+tIR4hr3Esy
         MvV4h8WxV19tMkSj4DPSsJnqU6zL+DA9AogovXsyFpoazycAR1QT1d7CnVZ4qCs8F6mn
         hZgA==
X-Gm-Message-State: APuU4Z96pLwRKGym5GH9en/6lJRpM4xllR/CNJNr6qNOea89M88HXNJf
	r63PtUQH3J75TjSWBWiNdEfLtuQewBLjvSlbFqydoIElULBO8+kUBnRKnBS1vw==
X-Gm-Gg: AZFdTZeSpBFxih8EN+mJj0l2aUZcZFLlA0ckVigeK2J6fvaNVrRogrUIZDySEsYIkVJ
	rAcw0FfkN+sddAarn0KbScMrlwqJZtCIVRP7Co9Bn28ARif5uz6rapcrTD5UxQsp06UI30oxOxF
	1QfbgOw/gfOzvjDaCQohAtEwtn3SM3yCZYFSKN7hHb3VusZCuOkWWctkH02pqHGy2CGHvKjwbn8
	9D5Idyjj6HkPYgbUDk+6xUEvGR7rse/kTdThHNC3djQ2AmkrnE0XIvFZEJkXg+tiw9yfVWW09l8
	YlQjKKfFt6TxDs+DoJhzLM1d1fMfHSmn2+a3c9E3xjmpgV43A5XbTNn5D2J735SIGbc/ywfUZja
	QjTy8JBY7eDQx4VbLAKGq906AprVEX0Mhm5Zcgqp6e4PtIOCANU1m7s2vMiN0jyOF8BOsAoXlP1
	+Locp8grjRWVkdI09l/CCw8hYJq0CSUTf6VXsMzlOXBSCd88rmqLurBMN6mgJInzv0moaiYStI/
	1pWT0WJk2Mfcl3cxDhDsPDFOoD8vTsP2YC2h6Vx1tBBrLpWtXuXqjWb7O6Cpc0lVURtSP+ifkLN
	Pqs8w17Orfw/1LczXEJyD13CsNUOhIfeLdSG9KTx
X-Received: by 2002:a17:90b:55c4:b0:3b0:a970:caad with SMTP id 98e67ed59e1d1-3b41c92ce42mr31659090a91.28.1796056038111;
        Mon, 30 Nov 2026 08:27:18 -0800 (PST)
Received: from [172.17.0.2] (ec2-3-42-157-118.us-west-2.compute.amazonaws.com. [3.42.157.118])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b41abb1b66sm54945014a91.1.2026.11.30.08.27.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 08:27:17 -0800 (PST)
Message-ID: <6b0da3e5.90095e73.901df.5ec3@mx.google.com>
Date: Mon, 30 Nov 2026 08:27:17 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============4984941560206452768=="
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
To: linux-bluetooth@vger.kernel.org, ahmetbilalyazicioglu@gmail.com
Subject: RE: Bluetooth: btusb: free skb and setup packet of deferred TX URBs
In-Reply-To: <20261130064751.50405-1-ahmetbilalyazicioglu@gmail.com>
References: <20261130064751.50405-1-ahmetbilalyazicioglu@gmail.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============4984941560206452768==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is automated email and please do not reply to this email!

Dear submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
This is a CI test results with your patch series:
PW Link:https://patchwork.kernel.org/series/1226369/

---Test result---

Test Summary:
CheckPatch                    PASS      0.40 seconds
VerifyFixes                   PASS      0.05 seconds
VerifySignedoff               PASS      0.05 seconds
GitLint                       PASS      0.15 seconds
SubjectPrefix                 PASS      0.04 seconds
BuildKernel                   PASS      20.71 seconds
CheckAllWarning               PASS      23.39 seconds
CheckSparse                   PASS      25.05 seconds
BuildKernel32                 PASS      20.96 seconds
CheckKernelLLVM               PASS      22.93 seconds
TestRunnerSetup               PASS      486.21 seconds
IncrementalBuild              PASS      19.65 seconds



https://github.com/bluez/bluetooth-next/pull/1252

---
Regards,
Linux Bluetooth


--===============4984941560206452768==--
