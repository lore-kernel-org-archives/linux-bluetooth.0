Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796835022;
	b=V8shBBenHRBsl6vtlmpl6iaFrfL7u0yieKqQdQpbSj4ua9n1ClWmVgCxQKMEixvPc37y
	 9I9+ulowBAJVYL9Pd0aUNBRa7foz2i5eiakLBTMmJaQwYDoRX7HEDOzd9q0SnFJcRJQNI
	 I4gdZAJvHhlMcBhvIpvraKdUqfz1F6P2NiinInEtf4qjN9TL4Y1OTr+VQNhLUBgIrSX6W
	 38ym6rFq/yy8a4/1ns6JNdtYdPW0hhOwYx7GYn/ylAtUv45WjAovZ/6HoWgvMZxo/knvb
	 LFeGsojsACfxn7Myl/JqfwpFDlSQaTPXQz4jq2YHOF50MVllA+bFQqX5MnKvS4ZsfBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796835022;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=SwDHqkWhprnjeoS7SyvY7PDbOEucnNdnwMdDjCGXbMc=;
	b=pJijYA3JHXxxGAN5SCwI0vnUgfXfc8Xr1Xu59QY/nbwRsfS32f+rG0O1FjmskogfdB3n
	 h5HcVAFSzrOjneHdoV6VP55b00oZDaGVy6/1m7G9z68sr1rQ0E7wUlFqdQB8poMQJ/vhZ
	 mNbTKOIvRXGM1Q12OBLctA59L1AxQo7bg44wLN+Sd6YaWRrKnMzQx0h/3m9fhZe0Cv0I+
	 5GQaVjQW38JIU4P8Ll2v32Fj24X7vRBlSroSOz25JeeYdNuBpn7mLvIxOWFxx9bxAD2SB
	 1pyhSqgLzxv9IKPF9o42dIAgjzdIdrRu+A2r4RdO5zV0WIPh0jRhu7C3AQVM3Z2KW7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XF4ql7E8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1CF8606A33B
	for <linux-bluetooth@vger.kernel.org>; Wed,  9 Dec 2026 16:50:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XF4ql7E8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 67A4A1F00A04;
	Wed,  9 Dec 2026 16:50:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796835022;
	bh=SwDHqkWhprnjeoS7SyvY7PDbOEucnNdnwMdDjCGXbMc=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=XF4ql7E880uXL7TMBrXjxPw/6ftOeU/inVkbi/mbPF62RjbyDxXU7k0K9hOqy3ZV3
	 3zhm7f7pG4UVjpcsxbzcGCOxmf5tCzuA9I/bJ/AgI7MVvxFdnHFEHvjyCjwE2RZg2a
	 hIgKIlXDdgA3TEVzyXWzF5Ov5YuuEI49i6GQ97ft6MGCV/X/s/7/2eEyNCb5BEK9bJ
	 UL6bucPfRLrMzahO9imNQdbWHdETl20pcWk5mdxdghyf7b6MZSyJMEJx63PZyb2dF5
	 UWaQnCE3thDYxXQa6jYCr6f1KZQ8aQMwPnkKOBpClN9Mp5Bgdfn1Ylgul+iYkt43jY
	 AAyfXVLffjg2Q==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 59AA93809A33;
	Wed,  9 Dec 2026 16:50:22 +0000 (UTC)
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
Subject: Re: [PATCH BlueZ 0/2] obexd: Add "IM" filter type
From: patchwork-bot+bluetooth@kernel.org
Message-Id: 
 <179683502089.2493506.18347654120598095387.git-patchwork-notify@kernel.org>
Date: Wed, 09 Dec 2026 16:50:20 +0000
References: <20261207073541.602504-1-sadiq@sadiqpk.org>
In-Reply-To: <20261207073541.602504-1-sadiq@sadiqpk.org>
To: Mohammed Sadiq <sadiq@sadiqpk.org>
Cc: linux-bluetooth@vger.kernel.org

Hello:

This series was applied to bluetooth/bluez.git (master)
by Luiz Augusto von Dentz <luiz.von.dentz@intel.com>:

On Mon,  7 Dec 2026 13:05:39 +0530 you wrote:
> The code to ignore unknown types is added first instead of the other
> way round so that if anyone want, they can cherry pick it to stable
> branches with minimal code change.
> 
> Mohammed Sadiq (2):
>   obexd/map: Ignore unknown "Types" filter values
>   obexd/map: Handle "IM" filter type
> 
> [...]

Here is the summary with links:
  - [BlueZ,1/2] obexd/map: Ignore unknown "Types" filter values
    https://git.kernel.org/pub/scm/bluetooth/bluez.git/?id=261d2ed5e5ae
  - [BlueZ,2/2] obexd/map: Handle "IM" filter type
    https://git.kernel.org/pub/scm/bluetooth/bluez.git/?id=7059c22db485

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


