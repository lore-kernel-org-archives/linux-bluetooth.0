Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797358209;
	b=EL36OXFRDoGBhnOCcubB1RB2BYaI4ZuiwoCjuG9upZxJTZKTBB/PBWx954bvXRFpYubD
	 ZyCBtXZiGk0Sjnc6jI8Xh53q7hdjCCvjo+pN+KsYpdhr3a2gCBrwpVjkYMtzrVCzJjyU0
	 Zd4TfWfrybH0+P4hRPIEa3LP9PJxNZ/BZf7cFvR1mHYIhGTvqY5MuilQwN0pTiEbmB9/Y
	 NaeYa/lvdTZffOLuPjr15tPSDFFp8NzldvGttcKezkPTr8JOHEuVhDTXypt5gIaUp0v9l
	 awSoZAF4Qrraoy3LyuJe9/ei1G9BH14U72shARzvWLz+vYxgDiRIDPyBX0bSWlORu4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797358209;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=iMUZP107Bx/mt6orIQcsrmJT81V+mnDXGAPE74p+sKE=;
	b=AGKyHGba4Ktl71fU8ag+fSuw2MgltGx5xKGcC9zc1OM8NQLQwNMszG8yRexLosaKOo20
	 /3Jo0AtA03l2TuU5YWM/ROSrIMuEY0MaylwfJfKUSXJRu+RlOIW+S4Ehnr4cHgVXHhVin
	 Gs8m3rK7OrnF5GekuSQbvDHEPKjH1Ex3f980JrZtWrlpYoLOBA3xOAWKJUuzrzngNFVhE
	 gOtRL1NeIjFOfX1ELM3aoMvm7JuThlhvrNujqQ169rQyyvYu+4RUyNyqc5Jah5dTGb5ro
	 JtzsMcOkxLLLNqb8QOGIMQ1VHRJJDSiGpN2tycrlcp9SbQVRIwDlHS6R326ZKDb83QQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OJlNuXf2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAE7D606A31D
	for <linux-bluetooth@vger.kernel.org>; Tue, 15 Dec 2026 18:10:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OJlNuXf2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 619E61F01564;
	Tue, 15 Dec 2026 18:10:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797358209;
	bh=iMUZP107Bx/mt6orIQcsrmJT81V+mnDXGAPE74p+sKE=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=OJlNuXf2WgTmIWExor4/BHhbzAfgDcDPeAAnXa8U5tGVJ1kGkzjlKl1Piq2Z/AC9L
	 KlpddcVtp6ouvvXXHKH5Daz98KMMYLCmfg8/9mwOa3sGp+DnF4114bmXMPZp61NV1T
	 463SuSmgRZrXUF+tBoK+8icHxu3lw8qY0uK2RkifaHFxkpaL36ukwUv/Y8tPqSBvm8
	 Y+JzBT1yqzVQpuRVaQVO3LI+p+u1JrqXa7RdgzUeUBH2uh9COgZONIdZgj8M2SU9c9
	 cNqjU3J3lGq+BxPr1NXTx5gj0Ax91tVvfSCYa6ei/voj5ZBhLMQVgmv90si63b5WyP
	 nEw39o+MeGmwA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 59A72392ED10;
	Tue, 15 Dec 2026 18:10:09 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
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
Subject: Re: [PATCH RESEND] Bluetooth: lib: Map Connection Failed to be
 Established to ETIMEDOUT
From: patchwork-bot+bluetooth@kernel.org
Message-Id: 
 <179735820789.581697.6398176048989373039.git-patchwork-notify@kernel.org>
Date: Tue, 15 Dec 2026 18:10:07 +0000
References: <20261215124016.2361638-1-simon.mikuda@streamunlimited.com>
In-Reply-To: <20261215124016.2361638-1-simon.mikuda@streamunlimited.com>
To: Simon Mikuda <simon.mikuda@streamunlimited.com>
Cc: linux-bluetooth@vger.kernel.org, marcel@holtmann.org, luiz.dentz@gmail.com

Hello:

This patch was applied to bluetooth/bluetooth-next.git (master)
by Luiz Augusto von Dentz <luiz.von.dentz@intel.com>:

On Tue, 15 Dec 2026 13:40:16 +0100 you wrote:
> Connection Failed to be Established / Synchronization Timeout (0x3e) is
> not handled by bt_to_errno() so it is reported to userspace as ENOSYS.
> 
> It is the error the controller uses when the first packets of an LE
> connection or CIS are not received, and when it cannot synchronize to
> a periodic advertising train or BIG in time, i.e. a timeout, so map it
> to ETIMEDOUT like Connection Timeout (0x08).
> 
> [...]

Here is the summary with links:
  - [RESEND] Bluetooth: lib: Map Connection Failed to be Established to ETIMEDOUT
    https://git.kernel.org/bluetooth/bluetooth-next/c/07cfe678da83

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


