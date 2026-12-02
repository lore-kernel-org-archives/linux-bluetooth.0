Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796241008;
	b=dyGmcoEUdxp0xPUOwAgJpcDuBkicC+jucq/eDvhn2rg6LxjSCOPTygSmVTIZ/8BviYY5
	 LLU66GkAhhMLynMGvcn12FfJV1rA9UKNayfBU/c+rAu1PKsEQLPFn5vZ5BbXugACCqOs8
	 GhfGWRNIHTLCBUVAxImd0ZpeSbCT5kGKrghWAmCyOyMaFUkSOu7u4EzU64GTnfRVBINRF
	 3yb1L4Yz5eOZDFTAyWPw2TRHgP6HCso3iP5veCdobeNXL2Gbe1FZw00OYtClNXl77pQ7o
	 SRpcxBrXMUSpTNQbhoiD8Ux92poILdP4sfTjsIBWA6N1gSh3AQe34Rd1JNl2S6+IAmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796241008;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=yRLKlVTEMUAPDZTQigl3fj+BkKdkiaWHalTfzOLRjWU=;
	b=JUYR1xnJtlKbtFgZ9O6qNszn/Wrcvb0g7qR0JU4a4VCDiUn8UT97e0/gYH3BabVBL5TK
	 K4tRqu1+odFNcbBWOCgAbQ8mhMKqF1yzPyYlolkfMLFFcv975Bu2f+Pv4MDx3Clf1IUBp
	 LITM8evQO9Vc0ktKmSfjqZQiUdvSVGUyMZuA09i3s8hjouHaxxfNZbj7dYHrBb7qDedXE
	 FG3w4BarTaDakqwnXiO2eNe5lvljU+haztByGwa8ykw2++4wWcW8303FrYV65vkgCKeaW
	 P1x2F8ftIBeWG03ugTcXYiIx3RW3/v9eK8+04XRkVUwHZhOx4ze18XshuT3nlBhF6Bw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A0cpSx7M;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C0F1606A322
	for <linux-bluetooth@vger.kernel.org>; Wed,  2 Dec 2026 19:50:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A0cpSx7M
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 01DDE1F00893;
	Wed,  2 Dec 2026 19:50:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796241008;
	bh=yRLKlVTEMUAPDZTQigl3fj+BkKdkiaWHalTfzOLRjWU=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=A0cpSx7MhNmYPN4A+mjX2aHh+hFzTvjvmKxIlijInFP8/QGNipXnnqHgXJND9kZ0m
	 xeP3mR+qOpDxOi44iX1X7EtF200ljqDQANkHKEXnndTm6CKK4ebamGWT1tZmAEXIIJ
	 hJDTI4UO2L5eRnPDRoE/vyJvMSbh+4nDIwFqGog5E997N5fUhOjqIhgXb+9sT8MsWy
	 n7wqWsSV5/CpEQBGoBTXmy/7TC2dCf0CZCKnPmRKKHMoI4PfmFvbphYAoD4tOLqttW
	 MvPqFQd61yOim4GqIrXpKcfIUcnV4oTfyaTFkVOKqSOWZhT8qVwlfexJGJC/NxW3+I
	 znpNI4X5uuCRQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id EB8A83808236;
	Wed,  2 Dec 2026 19:50:07 +0000 (UTC)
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
Subject: Re: [PATCH BlueZ v3 0/2] Fix mgmt endianness on big-endian hosts
From: patchwork-bot+bluetooth@kernel.org
Message-Id: 
 <179624100675.2151521.11767974995808543715.git-patchwork-notify@kernel.org>
Date: Wed, 02 Dec 2026 19:50:06 +0000
References: <20261202151738.1146722-1-nithibert@gmail.com>
In-Reply-To: <20261202151738.1146722-1-nithibert@gmail.com>
To: Nicolas Thibert <nithibert@gmail.com>
Cc: linux-bluetooth@vger.kernel.org, luiz.dentz@gmail.com

Hello:

This series was applied to bluetooth/bluez.git (master)
by Luiz Augusto von Dentz <luiz.von.dentz@intel.com>:

On Wed,  2 Dec 2026 16:17:36 +0100 you wrote:
> Several mgmt command fields are written in host byte order instead of
> little-endian, which breaks them on big-endian hosts (tested on MIPS
> big-endian, OpenWrt/ath79).
> 
> v3:
> - Split the set_blocked_keys() fix into its own patch, as it is for a
>   different command (requested by Luiz).
> - No code change since v2.
> 
> [...]

Here is the summary with links:
  - [BlueZ,v3,1/2] adapter: Fix key_count endianness in MGMT_OP_SET_BLOCKED_KEYS
    https://git.kernel.org/pub/scm/bluetooth/bluez.git/?id=de5ec860ca61
  - [BlueZ,v3,2/2] advertising: Fix duration and interval endianness
    https://git.kernel.org/pub/scm/bluetooth/bluez.git/?id=736384fcdc45

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


