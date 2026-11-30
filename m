Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796068807;
	b=h6jRcdbO5u3ZyNxapxXWG5i9RProrNTp4AnNI2MiuvPXZHXfkhCH1xPXLNefn79us3kM
	 RWFJJ1yDG7rcwXUp6ZFqe52UMNBSnWWbJ+vV5f6upz1KFmSfYxs3/kFfQaXohEp+i+LtR
	 VtBgkZZ/yzQkskhBPM26dbY9dFkoQYFyTaDmm3FwtHAU8XNgSuXfagnK29+9XqC99i3qj
	 mbeJlGOb6r5MlgFedVZ24Z39twscvHLbhIRUQkup9knda4BrXdapYUqM1RGXWEsHnhLSw
	 nKmXUav4efFVAqY6y2FnkrglUzLk5WBqthxg078ciYn7O7z/R9OXOI7J/JWIBWd/x2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796068807;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=pZ1PuHfaDh4xy2WWUNIAQS0TX920AWxMu+wjcV9g+lc=;
	b=2uMwbor7Hm3itQlHQBCPr7/zUV6sgll5XUueSTjy+Y8E2zv0MahoHCLRKDgGgy/nSwBV
	 6raPUh5sPdIRZATIHU978OTS0f9VXmE/si/Btua4jHROUC/S7JaLve6piVMllG0TGQwbO
	 OaBgUA9T1MWsrCWkEkfnPsVZWnlNdVwq/PVVpsYFdzeVs42K2xBT3yVwqOCpz0LVe32QO
	 ArGvqth/7bhKN53M4t5T+b0uB5IAbWZrBy36wizCchqV37VdgCHluaeFHHOHcDxe0tjsl
	 Xdq8UsWexxkjCBrLO9bcXOCOv52XVuv4Mwq5RZYik1VYVUb4SuJcrhRMbFVuJDmHMNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cwvywhqM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC1DF606A33D;
	Mon, 30 Nov 2026 20:00:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cwvywhqM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7BFC71F000C1;
	Mon, 30 Nov 2026 20:00:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796068807;
	bh=pZ1PuHfaDh4xy2WWUNIAQS0TX920AWxMu+wjcV9g+lc=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=cwvywhqMtvUE9hHcVlRGl2pitqqasuUB1GChpKHiysg1FVEFXLY0PPJMoL9lOjjWS
	 m3yYlCc7Fll27CFb3ztVtvcvTHL5Elpmg/YDkyIExTErQdzj0+dzAIZ+uql12mknZO
	 KPywm2mwDhIjoKwcLVZmzDYmc7qHnpJ89h+f9QmNXFF+f3ZJELKcOsRgRynvHpHTby
	 U1/ZzdlAcMQbUXXFTXynu8Uir5AotP2WwWCo2A+HwRaZ2Vy+v7Q349WKDml7+bw75F
	 owF8q1Iri1dA2BD4Q/HjZk//w4WVAHPyJXaxm+YcOVb9PgrWxJGZk39oQ3/jhDulxC
	 FxYdBK+KDS5Tw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 7185539E8A71;
	Mon, 30 Nov 2026 20:00:07 +0000 (UTC)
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
Subject: Re: [PATCH 0/2] Bluetooth: RFCOMM: Fix listener shutdown and TTY
 setup
From: patchwork-bot+bluetooth@kernel.org
Message-Id: 
 <179606880626.3991376.3477721808425144328.git-patchwork-notify@kernel.org>
Date: Mon, 30 Nov 2026 20:00:06 +0000
References: 
 <pm-bluetooth-objects-candidate-0218-followup-v2-88edfec8c72ed860e626-0@gmail.com>
In-Reply-To: 
 <pm-bluetooth-objects-candidate-0218-followup-v2-88edfec8c72ed860e626-0@gmail.com>
To: Cen Zhang <zzzccc427@gmail.com>
Cc: marcel@holtmann.org, luiz.dentz@gmail.com,
 linux-bluetooth@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org, baijiaju1990@gmail.com, jjzuming@gmail.com

Hello:

This series was applied to bluetooth/bluetooth-next.git (master)
by Luiz Augusto von Dentz <luiz.von.dentz@intel.com>:

On Wed, 25 Nov 2026 23:22:16 +0800 you wrote:
> Sashiko found that an RFCOMM socket can still start listening after
> shutdown, allowing release to skip accept queue cleanup. Reject
> listen after shutdown.
> 
> The review also found that failed TTY registration can leave a
> transferred DLC open. Close the DLC before dropping the port
> references and purge pending input when the port is destroyed. Use
> the existing RFCOMM_CONNINFO locking to avoid waiting for the socket
> lock while holding global locks during handoff.
> 
> [...]

Here is the summary with links:
  - [1/2] Bluetooth: RFCOMM: Reject listen after socket shutdown
    https://git.kernel.org/bluetooth/bluetooth-next/c/607f870cf6bb
  - [2/2] Bluetooth: RFCOMM: Close DLC on TTY registration failure
    https://git.kernel.org/bluetooth/bluetooth-next/c/d29a04917047

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


