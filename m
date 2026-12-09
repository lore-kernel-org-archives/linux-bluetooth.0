Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796835016;
	b=syd9XKIK7P3VM+rcekeymTpxw6s7Akzv0nmc5pzZGzC5Xy7K3/j8WGlJNzt4noKbLVIa
	 9bc5pe12kLtABnuGFLdqgX9dZIm9ma33d/RzT6n9C5uR6P5C6M5Ci0Dc4pMr5a25JEC6K
	 HxsMHIlTsUvFtZ0Hqmq95pX4KFnVZMzpom5ebL++Q9ilZhsWo2cGm8Ecpsfs0uicGQMfJ
	 7g38V/chrGbUHkamnBYVRQC2C9vovzwA278TJkpieTNva1j/6BZssjfw0HWVOI+AzZywL
	 8VlmWRSuCdKfcrgQ4S1qUHewf7qKQjL3PIKzPf7h+1LguqDEocEJBL4ny9B74q7B/7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796835016;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=Hl52oml6q1eUi5fWgq1l2t1gZY25GtafkzSbv40tiX4=;
	b=M/oQmb8DoGvgp7IliFIyMOu9xryC1CcS188lVDoem1pu9Z6g5MI+Un0w/qpzRyaFQ0wk
	 guOL+o8+dn6Sj8ytGnyQ2TUlQx95ycVH5BA+XsJMLTcdmxBdlH/njuAzHbEXYOLxxxMBF
	 sHHgKQIPvVPa0Uz8j1/SY/yoA7HQp3ju5ai/Fo6F638c6yWNkIg2Fge4e3M9T8KSPY+Ne
	 Shk3v1b/fXI2LrGAFL64Xcuu+vyeRI6tVA6oTM+3IOZu76LU88ognd1/XJFdwqLED3qBX
	 j0kpcs/pI/U32+eQJ5fFWw7McoNcj1/AfCxcw3R6AKNYDAObVOhkGfu9r5gGbF2Lc6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="I49NKZ/h";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBD1A606A32D
	for <linux-bluetooth@vger.kernel.org>; Wed,  9 Dec 2026 16:50:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I49NKZ/h
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A4CD51F0092B;
	Wed,  9 Dec 2026 16:50:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796835016;
	bh=Hl52oml6q1eUi5fWgq1l2t1gZY25GtafkzSbv40tiX4=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=I49NKZ/h24k+jOViO0r81YsMNgoqk9zBBKWC8WqWBvXpgT3tDkuUweZzL614binid
	 c7/Qb/OuhAsTB+NQbI5Dc1p71JwZuuge3lajPrdg+t+8uqSwShs3hA7SK4ztxsCM5j
	 m++50PfEE3pDtQGA5AVVnMcvJQFpt8qMNFTitZmzuBh+mvFUiLW1NPZ7K2ePRc3g7r
	 aJ4vOA14/4d7Kink6ckSWblMO177rhsCS3oIWcnw5TtGsC3Orl6KU3/Bt0qSxKfzq2
	 RyfRGO5oPZ/pWpxjtxcUtoJkzYWQyy1GVWqBHcQShpnCS8nlsrE54kCEHwnc7NPB4f
	 k/2Egmirn89Iw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 96B5B3809A33;
	Wed,  9 Dec 2026 16:50:16 +0000 (UTC)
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
Subject: Re: [PATCH BlueZ 0/2] audio: Fix A2DP service stuck connecting after
 Open collision
From: patchwork-bot+bluetooth@kernel.org
Message-Id: 
 <179683501514.2493506.12449332124919739138.git-patchwork-notify@kernel.org>
Date: Wed, 09 Dec 2026 16:50:15 +0000
References: <20261209-a2dp-open-collision-v1-0-20d53f68519e@m4x.org>
In-Reply-To: <20261209-a2dp-open-collision-v1-0-20d53f68519e@m4x.org>
To: =?utf-8?q?Beno=C3=AEt_Perrin_=3Cbenoit=2Eperrin=40m4x=2Eorg=3E?=@aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org
Cc: linux-bluetooth@vger.kernel.org

Hello:

This series was applied to bluetooth/bluez.git (master)
by Luiz Augusto von Dentz <luiz.von.dentz@intel.com>:

On Wed, 09 Dec 2026 13:09:23 +0100 you wrote:
> Hi,
> 
> On BlueZ 5.85, bluetoothd ended up rejecting every Device1.Connect() to
> a headset with br-connection-busy, until Device1.Disconnect() was
> called. Its log points to an AVDTP Open collision, both sides sending an
> Open for the same stream: the analysis is in
> https://github.com/bluez/bluez/issues/2989.
> 
> [...]

Here is the summary with links:
  - [BlueZ,1/2] audio: Fix service stuck connecting when stream is released
    https://git.kernel.org/pub/scm/bluetooth/bluez.git/?id=8d20a6266261
  - [BlueZ,2/2] test: Cover A2DP Open collision
    https://git.kernel.org/pub/scm/bluetooth/bluez.git/?id=c9679f00912e

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


