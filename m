Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796152206;
	b=wXeFZmxb9Niy6o/HCM28BGekaegviIhWQnBpFsI1XW9Afs2W84I0SnQ/dDs4vnluFQRL
	 AnYQJ3gmcHbdF9bY9bZzYL6bYqhkO52icz1wOjQcSZWb4eXCWepRJP6s0GkM3aJv7AiSC
	 JbHdtYMFycSrwRrcT85ErSohOIjhRXU3nngyokghB1K6Ro0ZNb+BKxZT4bxify/DFSt0v
	 TC/1c7vF8Yuh2AzNc/WTmHX3Rdo4eAmS7xKPxCP+zeGpIKYhFca5hXw+mRYp1O/89aKZN
	 LyApu237aOO4634v0KdUP0GcaROchaMa59AkCpeIlDdHfNpz58QQ3c76CWQ+fn9dHyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796152206;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=xcIgvRV9da1EkmEcuQuGC5LeKZeeB1Ysm6Y5AWSCPgk=;
	b=piOwCcI17ljo24F6xIz++jn4WvLf0UzsGJbY+l8u68sG+RSBtKoDJ8JvMUSQgoRC6bMN
	 sr2u2LCLmPFRldQ/jg5qzEkQbK4csGwX+1nNDicXx9f+31K8lbgWLhPFytQ1h+vdL5+Dc
	 RJ+voI6BfOjK2u9AuyQ1Q3bOj8Sn7sb4JALv3+OAMgqOwarO/0GLE0uwPb/nt2jQowRMr
	 fDSgH9/x/C47e/gcy8jvN8aJVyzQS2kh3dsgxbFwRYGz6OXlgLUCxmy37Q6BMgEmbs8kO
	 3fUI7x9yo7qOO1mwn4MHrrXdJUveKl9pIUWO/FDP6CkHbjT2JFXu5jZbliJGRLl6d3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jal8KeoD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26472606A31A
	for <linux-bluetooth@vger.kernel.org>; Tue,  1 Dec 2026 19:10:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jal8KeoD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 013C71F00893;
	Tue,  1 Dec 2026 19:10:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796152206;
	bh=xcIgvRV9da1EkmEcuQuGC5LeKZeeB1Ysm6Y5AWSCPgk=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=Jal8KeoD8ZlI6QvWyiDU9YqtWMsiGh6LH/e5+BE0DVxxHYhXn/8+JMJLfhcya2jg+
	 jX5yH6rFTIzUCVQXAZZickU6YxZ1SaW1Kvz6v7paa1zOQkG3pNE2sYUftoE9wPy8BJ
	 2COJDlsHiXavyz7QnIRm1llmbWha+FN9fdxHFm/6vbTTgO4iTmPTULZ/KOj5eFv0Xt
	 nrOnO849ss75vrnp70VovvIqNQ+uegeQsJCvFbtK0Rj+zSYzbRn3N8e2xlwlLEDWrQ
	 53/PTnKllTXJz7cDSJMOt9kTb/Ym7apIN1fnj9uaU6pCGYLSO+pl7COkQnUXDdbDPf
	 GyFSAGKV4qJtg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id EBA2B380821E;
	Tue,  1 Dec 2026 19:10:05 +0000 (UTC)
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
Subject: Re: [PATCH v4] Bluetooth: btintel_pcie: Add support for paging over
 DRAM
From: patchwork-bot+bluetooth@kernel.org
Message-Id: 
 <179615220475.949304.17347921301540490317.git-patchwork-notify@kernel.org>
Date: Tue, 01 Dec 2026 19:10:04 +0000
References: <20261201055239.3518180-1-chandrashekar.devegowda@intel.com>
In-Reply-To: <20261201055239.3518180-1-chandrashekar.devegowda@intel.com>
To: Chandrashekar Devegowda <chandrashekar.devegowda@intel.com>
Cc: linux-bluetooth@vger.kernel.org, luiz.dentz@gmail.com,
 chethan.tumkur.narayan@intel.com, kiran.k@intel.com

Hello:

This patch was applied to bluetooth/bluetooth-next.git (master)
by Luiz Augusto von Dentz <luiz.von.dentz@intel.com>:

On Tue,  1 Dec 2026 11:22:39 +0530 you wrote:
> Configure the extended context info so that the controller can page
> firmware code over host DRAM. Allocate DMA memory for the paging TLV, the
> paged DRAM table and the pages it describes, and pass their address and
> size to the controller through the extended context info address and size
> fields of the context info. The extended context info is set in blocking
> mode, in which the controller performs the DMA copy of the paged data
> synchronously.
> 
> [...]

Here is the summary with links:
  - [v4] Bluetooth: btintel_pcie: Add support for paging over DRAM
    https://git.kernel.org/bluetooth/bluetooth-next/c/300bc8c397b1

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


