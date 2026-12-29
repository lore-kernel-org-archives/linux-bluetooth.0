Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798572010;
	b=krhKh1VM1t3bV3y0CrC+iGJjgabthufx+t4M3C8Zt6blUIV3GsY/6Q9QAqF678JqN09e
	 oNFKxH3hkT4uDsHL8Ka2B3EZgBI0TzBsCovY8gHGHrV5zI3YN5DHm9AkFlqHjdzPXi2bt
	 QA/RZ9uJYoglcFYW63h0gVmQ/V7tTqgO666vNm789cVNgFNwAM/2G9WFaN3QT4q/NVnJ2
	 inO+x8hJICtQkYKYk3xx0lwI43nyMFxv5fvCma2DX4lL2FhiOs2RsXwJp6ibKaVMcXGl2
	 FM0Xv/xXKzvd7PBCNKRxXO+4JxIqsXrTiqCOs3R0Ln/gTnbbzUpS93G6Q0b7C/h0pww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798572010;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=JaceMMda4JgTdGNn/vxxb+25+HDume1AJuyyFUa4JMU=;
	b=fFOsOK7K2Zyk0kMGobj4x3vrOQ8cnWZCauVLfaL4IFzKvq4Y1odIHCXyeeovLJHjH1ZD
	 t/50o5ZK74vHWoWiqDNeEcrA9bFiREL8HNLNvVzYPp98iDVnwr2mfSMqIkiXK420u0bUR
	 ug8nxeYfJHgv7hSyfz2j0yM6cV+ylMzcNdGLMnlalntAuvmjpp8yERVhGMRS65onMkAj3
	 X9sIHGjhb9BBDqtXuj1zCU1byfRcHkP1ql6hl9frGv+I1hgUNK83YqGlVXpPegnNfcjl6
	 k338+lQbpxRp6r5rhGF72B+MMrCQC+TzSv+Ww1uFEgBzzyW2YGXaErEe+5s+cKHPyNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XZcI5QEB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFDCC606A31F
	for <linux-bluetooth@vger.kernel.org>; Tue, 29 Dec 2026 19:20:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XZcI5QEB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 849EB1F000D9;
	Tue, 29 Dec 2026 19:20:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798572009;
	bh=JaceMMda4JgTdGNn/vxxb+25+HDume1AJuyyFUa4JMU=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=XZcI5QEBpeXM04E0oMPsa53uagWVZ5E6hXUAQtdMGx87NMaCZJnoqwwfppPed+5kg
	 pMNTAhBsyXR4YM/N9jSfCN4hwg70+iltuoemy4Pn91PAaBMSJdPnxfRHXlgHYnkekR
	 0hafSEAKNP5BYPYFddo1GFZj6hlUrbu963gwLZG3NCMrYMAYCXkIXgNKLhXheUyr/h
	 AwVbAtZIyCrpUgz3UX5glG+Lo6yZYI+52pkzY+zYo6HddxqG3QYcSGCY/U2uOgu0ze
	 70OPJGO3Yb45jNmIk8Hz8Qd8St4bEsF0Xoz4gJpWit/uOi1/TixtEJOKq/MY5S7nef
	 qtoGTcOVQlBDw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 79D2F380820F;
	Tue, 29 Dec 2026 19:20:09 +0000 (UTC)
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
Subject: Re: [PATCH BlueZ RESEND] avdtp: Fix rejected Close dropping A2DP
From: patchwork-bot+bluetooth@kernel.org
Message-Id: 
 <179857200804.3016627.3966606741406288211.git-patchwork-notify@kernel.org>
Date: Tue, 29 Dec 2026 19:20:08 +0000
References: <20261221093443.1228933-1-jakob1379@gmail.com>
In-Reply-To: <20261221093443.1228933-1-jakob1379@gmail.com>
To: Jakob Stender Guldberg <jakob1379@gmail.com>
Cc: linux-bluetooth@vger.kernel.org, luiz.von.dentz@intel.com

Hello:

This patch was applied to bluetooth/bluez.git (master)
by Luiz Augusto von Dentz <luiz.von.dentz@intel.com>:

On Mon, 21 Dec 2026 10:34:43 +0100 you wrote:
> A Close Reject carries only the Error Code, but avdtp_parse_rej() parsed
> it with stream_rej_to_err(), which wants an ACP SEID before it. The
> 1 byte reject failed the size check and session_cb() dropped the whole
> session.
> 
> OnePlus Buds Pro 4 often reject Close with BAD_ACP_SEID, so changing the
> codec left the headset without A2DP:
> 
> [...]

Here is the summary with links:
  - [BlueZ,RESEND] avdtp: Fix rejected Close dropping A2DP
    https://git.kernel.org/pub/scm/bluetooth/bluez.git/?id=1733603eba3f

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


