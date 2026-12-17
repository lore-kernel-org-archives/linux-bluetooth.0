Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797522454;
	b=wtcrcU/qMRAkCq6BRv361aUZnAJB6Zmrlb5LTfNaCDfmf/PQKdZOqUrBTgo+JkQ6xXSB
	 eaLbazVUqE/8s98JFG89Rhs05LWnXWx3Ee7gMSoSr3qAu2Xn/QXNvzJqMjQxUv3YAQY2t
	 qhTzEYlsW15P63Yfl3+b/DSlf0bEjjpod3q/qad3wncJ5eKwVEbWaoOzkDPnorn8PwTF0
	 QtmJEurntMMEqUDTIxaObBlawhgmBrJlpJxNrrIVFcNE0IVAFdwq101peAYdePuC+EadL
	 QoxyvqC4PmLBX6YTkW0JVL83A5bd/gMd/9ZvJk5Ls3aHgOFtvMY3/ZMu2EfBR4fBPuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797522454;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 Content-Type:MIME-Version:From:To:Subject:In-Reply-To:References:
	 Reply-To;
	bh=AEzaIRGYFty9cm2u5nfbjm7/MB5fx/i+v2XZzivL5pc=;
	b=J9ps5+50eRz9EyGONTVfUhPac1kEZW8vq5bhYNyOIA4qkrgq7iHKGYTDAYP/dxZ6bZ1g
	 6cS9v5958KjKViWcXniaYvUEX+3plCXP9oQdrnCzajK6McH26Pbg/mU2FbvLM+KobXP9U
	 I+3gPxuo2sANBT8oA8GsPKhBkaoTxqCiDfUp94tFLkplTbCCwIKvE6lK3IKjyyxCWwSqU
	 xZl5QQtxpxIOrK4M+plpH54ZZUpflH77lkvqwV0DQqrxNWEQUqxf1cPybpU6EUfZYV/my
	 sqEl9STwmRQBmUq+l+7TAVX1mEjCSODjERpypRpLEURGziC2knaweS0EnISgtpKWXYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CMkZd2eM;
	arc=none smtp.remote-ip=209.85.161.50
Received: from mail-oo1-f50.google.com (mail-oo1-f50.google.com [209.85.161.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87036606A31D
	for <linux-bluetooth@vger.kernel.org>; Thu, 17 Dec 2026 15:47:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87036606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CMkZd2eM
Received: by mail-oo1-f50.google.com with SMTP id 006d021491bc7-70b875f6f1fso834840eaf.2
        for <linux-bluetooth@vger.kernel.org>; Thu, 17 Dec 2026 07:47:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797522453; x=1798127253; darn=vger.kernel.org;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=AEzaIRGYFty9cm2u5nfbjm7/MB5fx/i+v2XZzivL5pc=;
        b=CMkZd2eMKuTX4U8+VhHJbxDeOFdKWJSr5ynIVb8nBCCovwojZVVL+5o0PIJb8rHTA1
         DrsvfeAg7MyoydavndyiKTWltWVGw+zmXVwDVEaW35ixZqVBKzc0uGx12p+9lbwrKxdt
         Gek+4arF5pWMs7Kj5o4p95BDiAo262+3Cwb7RY/txjNhDBsZbsrUv2bV4P/uUKrkRT3E
         LiCFRYMLqKRkqHRrpQ/jH+hf1Qrvvmju62tYUFB3yC61DE0bG6mFQKrA4OBkEeY6Vbv+
         XZtjNzUnzU3QPJFzHu7reYT9O8V6sNEUgt9dmAhQXhyFvE3ET1tHZSQ+yraqB0u0KWxs
         sZiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797522453; x=1798127253;
        h=reply-to:references:in-reply-to:subject:to:from:mime-version
         :content-type:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=AEzaIRGYFty9cm2u5nfbjm7/MB5fx/i+v2XZzivL5pc=;
        b=DUvhVfoILBxjMuD4mVT9SYTvIqGWOjm5bHC7I/3zax757h9UEuCyXZhMEPx8zcJtRi
         7mMrmGrwGYOL4QdAQsf1QclSA607Ra+FkYId8hdgzvUMFJXopezSPhbjJfCtf8iEWJ+B
         U+HH4+AJbGFchv0Q84pp7yg05qrRqGF6HW/GeBWaIrrPOOUX4jFQRePiKIbGWQ5aKdJn
         z/9bxj6FRKRUcW0B9z4aamDbF049LnOKKjy5AvcfrqCnqdQlXmPbv6EG2CRFNPFY0VUB
         nSYJI4MS7V7nbE2xLDGacuPp/bcUrnOL2LwXha4CozIAH0qoaq72MZiiZfBknd7QvmrU
         zAxw==
X-Gm-Message-State: AB4q+uEKWT56PX4hhoZiGoKt+sdg/qpviYK9p9lMgfWtyjSvLjrAbFOt
	ek1q9SLT+XwSpu7fiQdiURSTWQB/47rPy0kXzE0i/Pi8NYl8cEItLHhjBcB3zwBA
X-Gm-Gg: AZFdTZchKTusg60nozaSimTfr51tHb6jSxVsPdogznkCTpELWPBCwO2XNJ7DH8mVl/j
	g6TneblRj6MCbDg/Vih3Y2KiD2+r9eCXN8703FFXW7HQZYQu2PzhzgJgFQGVaVxIR+kdOA10FML
	ZOxYIB6kXtzpYU7D+gHqP34zFCxweF0fADIBdd2guD7ggq58LwGxZkZNjyNC5Su86vgbdXRkjJr
	+IrXFmzAx459P5Wiz/4D9uwcoxa23h70NRIgawb0PA1YVVjJf7bP30h7/0ix7hVPGCLwFro14FT
	zAMEytEk2s9x/+W9IHgN9no0OcPl/fQx6/DXDRX8GQ8TkHFj/E4PrT79hzzx8iqM7YyFLC4+VGr
	fHa6c4YtXK5iU/tTzA1GWaXlru2GxnkjQQD7d9NVt7U5LPjCvh+COdxemI3UADr2OBEHX64W+rc
	X/8sLIrXX70CbR/bTTuHaW8F2X5N2Fhejk/ClDqXvFPJfmpUNCiPV9o7U9x1e5bHtWqu8uKp9M2
	PFMJQR0s5A7iTlB5o1EYlRHNMh5xkTXCSkcM+WNmRvx5orlW6fCGhdd8pJRIUUKu1DMTB0JX3Qm
	dQ+70AJETqTbpq7ik5xyajOlZw==
X-Received: by 2002:a05:6820:81d6:b0:725:ffb1:facf with SMTP id 006d021491bc7-725ffb1fb2bmr1452168eaf.90.1797522453382;
        Thu, 17 Dec 2026 07:47:33 -0800 (PST)
Received: from [172.17.0.2] ([20.64.25.3])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71df9eb97b4sm8207891eaf.0.2026.12.17.07.47.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 07:47:33 -0800 (PST)
Message-ID: <6b240415.6b960c6a.a6a1c.e865@mx.google.com>
Date: Thu, 17 Dec 2026 07:47:33 -0800 (PST)
Content-Type: multipart/mixed; boundary="===============1191405709158242465=="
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
To: linux-bluetooth@vger.kernel.org, xuyuqiabc@gmail.com
Subject: RE: 6lowpan: validate the headers used by IPHC compression
In-Reply-To: <702a3867a84661386b85220a24eb45a0f0290076.1797519720.git.xuyuqiabc@gmail.com>
References: <702a3867a84661386b85220a24eb45a0f0290076.1797519720.git.xuyuqiabc@gmail.com>
Reply-To: linux-bluetooth@vger.kernel.org

--===============1191405709158242465==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

This is an automated email and please do not reply to this email.

Dear Submitter,

Thank you for submitting the patches to the linux bluetooth mailing list.
While preparing the CI tests, the patches you submitted couldn't be applied to the current HEAD of the repository.

----- Output -----

error: patch failed: net/bluetooth/6lowpan.c:389
error: net/bluetooth/6lowpan.c: patch does not apply
hint: Use 'git am --show-current-patch=diff' to see the failed patch
hint: When you have resolved this problem, run "git am --continue".
hint: If you prefer to skip this patch, run "git am --skip" instead.
hint: To restore the original branch and stop patching, run "git am --abort".
hint: Disable this message with "git config set advice.mergeConflict false"

Please resolve the issue and submit the patches again.


---
Regards,
Linux Bluetooth


--===============1191405709158242465==--
