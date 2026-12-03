Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796321707;
	b=Hf34iBzdYD1bZsn9xnuHQMXeeNdutpmtRU9uw0J7B/x46qievnfmHh8Q0Fdnanm8420G
	 Vt5YklMsxg9Uog4IMfXcLx/JClAAn7EWlaXMbXJdk111VU9dn6tL2N+NJWaWBanoECd6Q
	 GO7I1RgkqrOlT/z/CLdql8CKj16mLBv/J1mFgPH7dhwQFVyHcvY4HO30sEGcg7FrKXSps
	 4Ou01DzycI+SVs3oSN+PJJZ2eN96eAlmsUzXt7IRFKZQeCJz55VlKMLHZd430CbHyepMV
	 UQKJscU3fD3g6pbyDO1oC/8gpDlQ3GoNkWeQU0zmWP6MbcQewdVnA+3bHdMVI1XW6yQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796321707;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=6DTcMihXVuVPxBZe1li0TwqHL9ittno669zvCEkTi+8=;
	b=kG/URUVZxcpFzk2lYO8caFr8ywxvU6xRPkI+K4WVHaV3QKRhxa6Qu+4thdPYeeBhwbwy
	 QzrhMNbopzFVKq/LX2F3gK0iutHOgO851QJnpSrkjt14oVYm/P7/BlwiaH18YkW20lxz6
	 hhXqB3LaluhD+js3TjAyOEGZnYH8xyH1eCsyAuNF6BVhPO3LzZuvSU1l/kLk6XZiTkwfk
	 qEXCFmu+1EnKYzCrpdnj6R+ZNnLtLY78VoHPwnJMVtJq55qmHXddfvTONTb7h+oYvTa0u
	 YI+cAKnt6tYNn+RrfGf2g96QZy1RQvQAQBFh27r8vyu8KwyrWohFeBd8GF94TVsvJuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ED7mBfl7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00987606A322;
	Thu,  3 Dec 2026 18:15:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ED7mBfl7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 696D41F00896;
	Thu,  3 Dec 2026 18:15:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796321706;
	bh=6DTcMihXVuVPxBZe1li0TwqHL9ittno669zvCEkTi+8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ED7mBfl7FNhNxaJWADWqQ2FUsoWRD0Q2ciF7BJ9UU/0dT6dYJj4Kd2++crNcRySb/
	 r3r6pSc0SjjZ7WlTfwrbL4V2u03TLlZ8ZQkEps6g/bvqkSi2pXTUHfiQ1O1bc56ygk
	 8W9rCq2g2pCUwLgR4QkvphDZXwJotcQEkQ6NxF3pYfrM/AN9Q3ZxVHu/gh/Ido8vuB
	 rZ8hFtyUIS0QrUIm5Un/ZoDtWFRZGinnhiofCWIBeRY67gsEei6qhRYteuWAjAJ4Lj
	 GLiopW/o1fKPFLqQWIvxrDk28YFGgs+1KchJ754ZtX1O/orFx7gmF3x3oAUF5MwXEt
	 ZI//gs0L4UuoQ==
From: Sasha Levin <sashal@kernel.org>
To: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: Marcel Holtmann <marcel@holtmann.org>,
	Ajay KV <ajay.k.v@intel.com>,
	Kiran K <kiran.k@intel.com>,
	Rosen Penev <rosenp@gmail.com>,
	Nathan Chancellor <nathan@kernel.org>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>,
	linux-bluetooth@vger.kernel.org,
	llvm@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] Bluetooth: btintel_pcie: Fix context analysis errors on req_lock
Date: Thu,  3 Dec 2026 13:15:03 -0500
Message-ID: <20261203181504.46492-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <CABBYNZJmLOs-kt8AfjwXisxGGnD89b0=p-DLNkKg=_eiuiGLjA@mail.gmail.com>
References: <20261203105952.3324247-1-sashal@kernel.org> <CABBYNZKQc-YzY+q+dhT4+PuN-bbFtCKObwnB=SHD0SD0dy3KhA@mail.gmail.com> <20261203175322.4123696-1-sashal@kernel.org> <CABBYNZJmLOs-kt8AfjwXisxGGnD89b0=p-DLNkKg=_eiuiGLjA@mail.gmail.com>
X-Mailing-List: linux-bluetooth@vger.kernel.org
List-Id: <linux-bluetooth.vger.kernel.org>
List-Post: <mailto:linux-bluetooth@vger.kernel.org>
List-Help: <mailto:linux-bluetooth+help@vger.kernel.org>
List-Subscribe: <mailto:linux-bluetooth+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-bluetooth+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-bluetooth+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit

On Thu, Dec 03, 2026 at 01:01:48PM -0500, Luiz Augusto von Dentz wrote:
>By clang 23 you mean LLVM=1 as well? There is a ton of other errors if
>I enable CONFIG_WERROR so I assume this is just checking for new
>errors in which case we need some sort of history to compare to.

LLVM=1 is the usual way, but CC=clang is enough since the option only
depends on CC_IS_CLANG.

You don't need CONFIG_WERROR for this. All of these warnings are tagged
-Wthread-safety-something, so your CI can just fail if any line in the
build output contains "-Wthread-safety".

Could you send me the build log with the other errors? I've been
fixing the new clang 23 warnings around the tree, so I'd like to see
what's still there.

--
Thanks,
Sasha
