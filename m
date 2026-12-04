Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796400609;
	b=XAmMHIvZ4tdUpQygXxGW+RuYjruq0cISXb8Enfe/4aDCPCtifc7A0OvIvOjpd8nlKG5l
	 ZlFtpfEGlj8JJ0G4iQygLR/fVziJzIfFa2y5XwedC7jwTD1l7n8z34XDaeQbhIMEzL4aA
	 QwCFbTvncuc3T5NamTAuwSbgXWJM5y9DaruUn7hapgcpf/py6Qrh3dReTZ6yo5AUn73Tp
	 bvT1Ph6CWMXvTsNZ7XuCpsp5YLXQiwNZQQE0ilxu0+V+HzDtG1pCSDYX7xStiJNDruav0
	 gdULLhMxap5BpZys+22g6HUGP/jA8f/CqGCauXgTmPsmQB+U0Ocmc9A5+04uoKxqcrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796400609;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=RXuoYDjHiZn9O3uvA98nPlqAkpm/RmVcWwctzIX7pQI=;
	b=AHqQYzOAXjXVw3+KveICaSXB0Ur2/koFCTquRs+qiKdJ0eU5EPtfnseRv2jmgZG4fouG
	 aPX+MLnLagX5A0q+JfNNoOgBqKEMIOSPSrNy0u3zm2ock5GEjPmj1joGfy3I6W87y5FSv
	 zWyY/DBA3oah2fMirh6Jbigi99sfkNTLcouJaCMoLtazPNUTemQ0vqzPj3iJQz0dSt5Tf
	 oSmconPxlGNf2T5r19uaTGqXvv1qMxtg/jOV19/zRVYIdnYtFneKuO1b/IEXiRh15wb/D
	 9/Kl6YbRv7kImmBAHrLPegfCL9KDR55COz6zXaBJXKZtrNuzljjFkZf0YuSVJKqQVHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Sklz7fUE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12C1C606A32D;
	Fri,  4 Dec 2026 16:10:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Sklz7fUE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9F7C61F00897;
	Fri,  4 Dec 2026 16:10:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796400608;
	bh=RXuoYDjHiZn9O3uvA98nPlqAkpm/RmVcWwctzIX7pQI=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=Sklz7fUEuHmjdQR4bB8hyy/yNBBKPoDLPLuHCgRLEB3M2wOJZjyB44J1nngvNPUSl
	 CQFFHT4QwyVJv+iJVVu7DN5ow5M8+yONSKuzv+/Sq5J2+GqAU54kHZhoBQ+DK0OVzJ
	 gZlI3S2tJqj8dUTGzV3n+355Fr3kSh2k7aLiuVJ7FreyIqdGppYBRXp78hF5Hip8zb
	 LDEFvxPR7XWoxLt2cSR6MXGClbLsqAUQ1TjCFYDmMvqYeL0J2PETUGZ23sOqKlcHCi
	 T4HzA+zpOSLq/muLw0hVwcjgGAltK64qUJQLMdlgnkwWbribWD0QG1ApFgJXALd6ud
	 P8rhAJejepfSg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 96C833808236;
	Fri,  4 Dec 2026 16:10:08 +0000 (UTC)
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
Subject: Re: [PATCH] Bluetooth: btintel_pcie: Fix context analysis errors on
 req_lock
From: patchwork-bot+bluetooth@kernel.org
Message-Id: 
 <179640060715.1250723.2148150903362749738.git-patchwork-notify@kernel.org>
Date: Fri, 04 Dec 2026 16:10:07 +0000
References: <20261203105952.3324247-1-sashal@kernel.org>
In-Reply-To: <20261203105952.3324247-1-sashal@kernel.org>
To: Sasha Levin <sashal@kernel.org>
Cc: luiz.dentz@gmail.com, marcel@holtmann.org, ajay.k.v@intel.com,
 kiran.k@intel.com, rosenp@gmail.com, nathan@kernel.org,
 ndesaulniers@google.com, morbo@google.com, justinstitt@google.com,
 linux-bluetooth@vger.kernel.org, llvm@lists.linux.dev,
 linux-kernel@vger.kernel.org

Hello:

This patch was applied to bluetooth/bluetooth-next.git (master)
by Luiz Augusto von Dentz <luiz.von.dentz@intel.com>:

On Thu,  3 Dec 2026 05:59:52 -0500 you wrote:
> With clang 23 and CONFIG_WARN_CONTEXT_ANALYSIS, which drivers/bluetooth
> is opted into, btintel_pcie_yoyo_send_hcmds() triggers two warnings, and
> with CONFIG_WERROR the build fails:
> 
>   btintel_pcie.c:981:2: error: mutex 'data->hdev->req_lock' is not
>     held on every path through here [-Werror,-Wthread-safety-analysis]
>   btintel_pcie.c:1049:3: error: releasing mutex 'data->hdev->req_lock'
>     that was not held [-Werror,-Wthread-safety-analysis]
> 
> [...]

Here is the summary with links:
  - Bluetooth: btintel_pcie: Fix context analysis errors on req_lock
    https://git.kernel.org/bluetooth/bluetooth-next/c/6e838bd6bae4

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


