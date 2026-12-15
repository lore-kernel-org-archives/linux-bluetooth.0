Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797358212;
	b=gb1jiJ/i4az+FJ5myRtJxKSbfzikWul6kSt/njTajIKdzzgDYOA4ZAtvzN1Mk60m0I2F
	 J6eJroASw58pdFst00w7KQJVRHLTHuU9zWqe42cxtgBT7kmbI7aUJQSwVywSAeRVSV2PW
	 Y3iP0hTpBB0XN9DrEuqjgiNfg0m+P7SOBgd+B3Vy6eAKQXd260DYgZ43AqohTWCWiuQJV
	 tRQggBE5VvfZ/RZcE5zW+xqcBlwHoQehLMD+DhmswdyMVk1E6JS/Hamf33NkSywykbFnJ
	 0R84yHQ8FhnGFj/y9MoonJkOwMJjvX9wYXj33o4oWJdzvWLqLRmPVCBeTOS82eJ7BFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797358212;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=LZvVSJ2T2rX0gJTLnIbwHFG2xvr8894geSkPC10wc5g=;
	b=ylFDl1bSO6j/Tp/cutR/YBWB+0TrYYgfMb/3ChCdW1Y3MKlggZfctvOi47fz0emLDWyz
	 gUebCP/cElpqU81wYmERXVe5BHLTgGOkMPfduhhvyXujIjz0DJo6Pl5BeWzTfPsqhy4p0
	 xzkBql/3SmGsqr/4CvpImCUhOpZLVX7CXWCy+FkIzg0nPZGPWdcB29f9GQ6mNxrb2vDmo
	 xirzTwAw3XgEJG2rLcPyiYKfpSq/XKbh+B5gYyc4GztFYOQipTpihX2C+OIa+3/RKqLG0
	 9Jbg6l0u3VzEZs1q4XB3vxVuKrGeFZCvweKDOPnHkT+dJQCEwkGXoPhf/LxvtId1/DA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jzjuCEP9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64885606A324
	for <linux-bluetooth@vger.kernel.org>; Tue, 15 Dec 2026 18:10:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jzjuCEP9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 428561F00936;
	Tue, 15 Dec 2026 18:10:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797358212;
	bh=LZvVSJ2T2rX0gJTLnIbwHFG2xvr8894geSkPC10wc5g=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=jzjuCEP90rx+qdx3Sai0DhMaD4w8aNW6yFRa/MlLiP6ipd9I/MTEZaDhCPxbd+j0J
	 RzE7Lh7lhEWxoEqskfgj5diV/8NpfISJ+ITI+tGCMZJr7tJhqMeg9ElI7yMF8eZePs
	 Zn7nWYsdkSQnalOE/7N3tpgNEJKDDM/lNS6UttGKbPSNif/2zWR52Kc+/6DIo9W4MP
	 VWa6DYlsXaAGOgvYVf2PYVlBU8zNjP/egX4GRSOfkB0IRT22ZKBQBsioYzR5jhaY2a
	 jF0oDvnYnTD33f5JGfygOiQXkp6b6NrwRYOoMAb31BtUQYPrkm7UOfk+RUVwpv6S8X
	 /mTR4iUA1gj7A==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 37E0B392ED10;
	Tue, 15 Dec 2026 18:10:12 +0000 (UTC)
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
Subject: Re: [PATCH v2] Bluetooth: RFCOMM: do not match listener sessions
From: patchwork-bot+bluetooth@kernel.org
Message-Id: 
 <179735821089.581697.10383034564888508215.git-patchwork-notify@kernel.org>
Date: Tue, 15 Dec 2026 18:10:10 +0000
References: <179716486536.51964.6363875139685110250@gmail.com>
In-Reply-To: <179716486536.51964.6363875139685110250@gmail.com>
To: Zheng Shuhao <viennaoffh@gmail.com>
Cc: linux-bluetooth@vger.kernel.org, marcel@holtmann.org, luiz.dentz@gmail.com

Hello:

This patch was applied to bluetooth/bluetooth-next.git (master)
by Luiz Augusto von Dentz <luiz.von.dentz@intel.com>:

On Sun, 13 Dec 2026 20:27:45 +0800 you wrote:
> rfcomm_session_get() matches sessions by address without checking the
> session state. The wildcard listener uses BDADDR_ANY and has a zero
> destination address, so a connect to the all-zero Bluetooth address can
> attach an outgoing DLC to the listener.
> 
> The RFCOMM worker handles BT_LISTEN sessions only for accepting
> connections and never processes their DLCs. A DLC closed on the listener
> can therefore retain its disconnect timer until the listener is removed,
> allowing the timer callback to run after the RFCOMM module has been
> unloaded.
> 
> [...]

Here is the summary with links:
  - [v2] Bluetooth: RFCOMM: do not match listener sessions
    https://git.kernel.org/bluetooth/bluetooth-next/c/cb3bb88c94da

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


