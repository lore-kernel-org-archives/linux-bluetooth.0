Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.159
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798886213;
	b=FMPGXSqoBFlIv1/ZD3Bh0lPNSyeayKin7l5zSM0q+YlhjbzOGV8P52n614z5SpkTLfzm
	 ZicPXlV7hJDElldAQy+VEPBXKtF2qNWWxNIQL6dqfzBHaZaHyKhaBza+YLZLwrjwxXSu1
	 shmlkYBNc1ktoW56KpQYIahu1ook86WgyOk0dHmn6QECkU8GxYX8dghT0seleupZ4Mzcc
	 u95e+zuVUr9HLGKHY2oB2xQ27nOfynzO6Adfp4IAY6UXzeGwIs+d+5AXHMvDdeF3YqddV
	 SunQJZAu5fw5+mP8mLgAQBY8NYxQT7edS+w9yJiD+weMbq++Lq6PAPGKDE3PopYnj+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798886213;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=l5PiqIYp0VFzjjwJCoWJqz4viCXSYyuH8/vfvDtsqU4=;
	b=1LfIPQpn6fLYBAHUkp/WQUYxgXEvskK4bL/ELag5DD08zT4zkhYt0bI7TkT5lqFAVfFT
	 ELblZw8+RJpS5PyVZPK2XSo/hbLG5oEdYs6fEmpopTqunu52seYBRtfiOkjc5NNPJYFrP
	 PyHWwZ4FfizF04zz7IXfUwHb+IxUCpD8YRLCy+ljK2egTqZ8OFHfzILFGWc0V/2X7HXx/
	 +9qlG0Fu96L5WucK1SbkMsXmT/mf5uNSqA2QRaWmkHZR9Q4Z0mclLsyWZT/xZ6QcOdpg7
	 5eA6AZVoHsdmNHw+naCIAnuiBMk2eFJw0ALba3YPU547SVOYIAWRBySH9VG4i0y2XZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=astier.eu;
	spf=pass smtp.mailfrom=astier.eu;
	dkim=pass header.d=astier.eu header.i=@astier.eu header.a=rsa-sha256 header.s=fm1 header.b=C5947nPV;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=yxMDv18O;
	arc=none smtp.remote-ip=103.168.172.159
Received: from fhigh-a8-smtp.messagingengine.com (fhigh-a8-smtp.messagingengine.com [103.168.172.159])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 612D9606A683
	for <linux-bluetooth@vger.kernel.org>; Sat,  2 Jan 2027 10:36:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 612D9606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=astier.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=astier.eu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=astier.eu header.i=@astier.eu header.a=rsa-sha256 header.s=fm1 header.b=C5947nPV;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=yxMDv18O
Received: from phl-compute-06.internal (phl-compute-06.internal [10.202.2.46])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 7EB851400293
	for <linux-bluetooth@vger.kernel.org>; Sat,  2 Jan 2027 05:36:51 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-06.internal (MEProxy); Sat, 02 Jan 2027 05:36:51 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=astier.eu; h=cc
	:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:message-id:mime-version:reply-to:subject:subject:to
	:to; s=fm1; t=1798886211; x=1798972611; bh=l5PiqIYp0VFzjjwJCoWJq
	z4viCXSYyuH8/vfvDtsqU4=; b=C5947nPVh/AOXXKnFyDr5sTlUj4tb/fQrGsCx
	9GO2SxPcv1uYaT0MIXjRM5Wr+oaSjxn0Jwxw/XoP1FktTn+4tTEjIs2JpXq9GMWt
	jVCjkxbjkzUfJctksgH8LbKQLxrxaSzobY3NVSe6UUgXcFjKpHu5t7EsJMVozjr1
	S+ofMVZo9tMTlo2Xlp+BbEo3oLSvetPVkda0IK0XiK9IzKRPHikoyvksSr9N7wJF
	S6OYl1R3XJ5OVDlswEq7OAaRrwx33OTNW5fLq2qiBwM92dAqKsfXbR5pqoq5mAzn
	HMIa2APC4lFayQ+GyUzPWD7JSMYYIXX2C3yBrMYSb6edXHXxg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:message-id:mime-version:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1798886211; x=1798972611; bh=l5PiqIYp0VFzjjwJCoWJqz4viCXSYyuH8/v
	fvDtsqU4=; b=yxMDv18O7ZF7+ajFiSpE9Q7V3BQV4bW78Ad4ZKL8V5BP1uep6zb
	sw3VzeNJIabcYBIbS/Oj/l2bqdXGODskY2wAWmdPWuEnCjTiQEptCf2j1v+7CxlM
	Gp12zf5y79PR2H8ffszofT6KNHCX5xZYRHylQLjxZwKbk27zFpxh5SjnF1lEJ5Va
	tqNQypijQ6ok+uaU2FrQzjlMWbtniqmYPdomrqwZ7eFBjfywUiYkIaLLjy8GBa6B
	xxQ1i51OulgjEPQypR3wGG4iQLolqPixaF9xWEHr2OlQ+9PvbJkGol2JAxB8AAjd
	uGh7fWCnQxDMjbG4NP9H+lzq+MTI2bW3uvw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=astier.eu a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1798886211; d=astier.eu;
	mf=PGFuaXNzZUBhc3RpZXIuZXU+;
	rt=PGxpbnV4LWJsdWV0b290aEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:qHh1JBtcBi9Ni9ZuwmW+Q3fLo0/OXRbfFcxSwY7QdWp3/iC
	eWNGFD+BSaITAGj00ZtzmkKWFw04d2opZcMwr5TgshcUEwTlN46nHX60IVoZg8wg
	Cuh78cJEa6pH5jamP6O7anISUTCitHtVA/bxdHzS3Xy7HW4+8SRte6tXmXkiXYEl
	XCLTWTX8Obj/g5alYV+VuSZB8XKPy+WVLeIWaIFvBlv25dI7yt7IQezM88UGqiAP
	x/hiMx0kMSj7Z+4R8+gSKmG70iNaw9W+h3fYfkU7arb4qGjtPzhO7xNlfdHQoGxX
	9Ou3q0VllJNwT/ijtwB6P4tbI1FCgf0HYPWL8dw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=9;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	message-id,mime-version,subject,to;
Message-Instance: m=1; h=sha256:jiNOkAQH5D07kpC+nDrxFbQCkUIdCCAmpyluTWnRpE4=:xvU/sLhI2vwvjzIt9TCxBQGAzq1axRXiAF/mKVi36Yc=;
X-ME-Sender: <xms:QtM4a8d7ewFou0RVl31TMYObFaq-RaK_AvHMHGSSBAnbkMRQy-GlcQ>
    <xme:QtM4a-oz3lHrTbpR6BfPLQ7YZ_PKiJZVnaK3qBe05o3rMWewGwn5HYXJQC4P3YBVX
    rlOL0LellpJXbpB4ua1Zxl9Yq3Mk12yWv4WJCxPm1EdENTJgF15eK8>
X-ME-Received: <xmr:QtM4a-NS_w5H7o6JaH3rb6-zQ7BtLaZP6olN_eijQnDyCDjghH5wyc0hGP4TmkN7m01r5439Ix-Btlmm5CXYPA>
X-ME-Proxy-Cause: dmFkZTE5+dmw5Us461SWCm3hiSai4x+KBCD1GLSCIk3nwDXLuUtzI0yFAmc0T1mZ8BhEPe
    jWkRjayFm1p8LF8n8E4X3LF3AIQ1MVj+Md96On1rRWQicQ28e2m7ydisgpUxkJ2lzN9/Hs
    HkuIwwSDAm0steB1kOzvkKowQ2iMhU4hYjhkN0yz+3x3Ybf8Dt+6oFDeabWd/gXGASMbcm
    wZJ2oW+BDqBpVi+YBU37yCky8E+LKkLnD7DaThwR9IQ3lMYEQ7u9YjxDCr5ZalAnVoZf+Y
    zGwUFigZGrdRsDTIhzrEUnY4TDh6M71mOxAMddBadKiWoDwk1nAuj1GL4+pVl7WY5ZjySi
    1Jjk7adVgwvBrX6BtYQTL4lke7VrTSIkVCLk4LDD/7wlXmBkhmJLo4HxndoFK7LIvN0U5+
    bKH0PHWsxs7Q2vhFP9zN/3SWVCic88F6gMRX1Y9SyVKn7RY4+ca+AeysInjHW8WTpBbUQv
    FMpQLQOg59/wrQRJQRSorxZgC8nnwxN5AW5Ac8jD9C7bRV7RddB0wSPWTZ1acORyBEu0xm
    ZWzEkXWedHT060WIk9tZn28wd03P7kr10k/7J8WNaCyxewfPOOIZATvAeQy042VMhwRjaH
    zmUYNWHFnwCyCJCAiPjGjkfmf3HLGPPW1S1r+ZmxVPX5a+Rx1Wo5m4cdxl1w
X-ME-Proxy: <xmx:QtM4a5gjPoJdHBy2QQgKaNDV3A9J7_HEZd5reSdTKlvv-ims5H1Q1g>
    <xmx:QtM4a5vwNVx0QRkCsrb92q6_Sn1PhrpzkGRxiP-pJrf1GvxjJeTKlA>
    <xmx:QtM4a1i1eyLKcurVzWq2sLnQQunDpeHsHE48TfGKeMl0Li-5ntMDPw>
    <xmx:QtM4a3Ye16wTGLztSa-Vnb9zTBTrYjD-cJON57jLTHVexYbdp-RTQQ>
    <xmx:Q9M4awkpKoQPYzIwG7WMiXKSqaYH5vzfebsJu8dz2n_jBfC6_j_YgJPH>
Feedback-ID: iccec46d4:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sat,
 2 Jan 2027 05:36:49 -0500 (EST)
From: Anisse Astier <anisse@astier.eu>
To: Sven Peter <sven@kernel.org>,
	Janne Grunau <j@jannau.net>,
	Neal Gompa <neal@gompa.dev>,
	Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: asahi@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-bluetooth@vger.kernel.org,
	Anisse Astier <anisse@astier.eu>
Subject: [PATCH 0/2] Bluetooth: hci_bcm4377: suspend and resume fixes
Date: Sat,  2 Jan 2027 11:36:41 +0100
Message-ID: <20270102103644.350119-1-anisse@astier.eu>
X-Mailer: git-send-email 2.98.0
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

The series fixes an issue with resume for my bcm4378; the bug is easier
to reproduce with powersave or powersupersave ASPM policy, but should be
reachable in default policy too.

I'm hesitant to add Fixes: because this substantially changes the
suspend/resume implementation and I'm not sure I'd want it to be picked
in stable release too soon.

I don't have all the hardware this driver supports, so collecting
tested-by here is particularly valuable.

First patch in the series was sent earlier, and a reviewed-by has since
been picked-up.

Regards,

Anisse

Anisse Astier (2):
  Bluetooth: hci_bcm4377: fix completion ordering issue
  Bluetooth: hci_bcm4377: add ack mechanism for sleeping

 drivers/bluetooth/hci_bcm4377.c | 70 ++++++++++++++++++++++++++-------
 1 file changed, 56 insertions(+), 14 deletions(-)

-- 
2.98.0

