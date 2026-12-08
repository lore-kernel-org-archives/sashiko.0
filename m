Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796732443;
	b=4EBejfPvqon0ndDw03qPq4A7ZuFJWxMYyHETns+T3k+IE2xgZD1noeSTjz16dyrnr2hh
	 /oC2xxiHmErvRKvKi4fztkv53YjxLqRy16MnwEcu68h3ukBnZ1g98QQ1WsgjBv80ol0M+
	 pandtPJmMRqHnPNhmBp4Q87O1pO8PGrY5kxXrzDMqYXZ0Vb+k19jbA8nu1RZdy0YHiCYs
	 PwApjQ64uP7111RoBC+FEzTrX7yjgiI45tuMNLpjDTUyN3I6l1w2UwH6j6bZupVohno5c
	 C5LEsVqi303Zh6MoZ0y31XLx3OSkKubM+FIqRiQUeXW29V27yyH2rv9n+kbjcKJ4VMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796732443;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:From:To:Cc:References:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=0/fA7dAXZriGSJKwuIS9l8aLe5JdGa1L+s5VSIzbFZs=;
	b=CBpvnEq6fXgDlwLneQZVWHKdzE9WcmKmtrV//Ix+yoeOw7jED+CcKivxd1dqMldsOalB
	 OCTUPFbUfs1vjzRll8z392nr4ofNrsNcIdHDBAW9oH8bD7d6Ym67ZN4QMppmJhv6XDPD6
	 QideBiEVaNEddhup4Gim3aNV0h/XlZL/0avSt35B35hvIQ5QQ30iqetAPja9Afo4S+GKV
	 fr0oi8CeaZP78O6oJHaknikUpvy8ICbM4/c51FRMjCIdIYpwXd3JBznfK9h94CJXSf4Tu
	 tTCzBxw5MY19YX0tWJK1QLtmkM+PmVs5FSolYm3wWG684UDnUCrvzun2K+DDYgnFQ9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=Ivl4OjbQ;
	arc=none smtp.remote-ip=115.124.30.97
Received: from out30-97.freemail.mail.aliyun.com (out30-97.freemail.mail.aliyun.com [115.124.30.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 552BD606A32D
	for <sashiko@lists.linux.dev>; Tue,  8 Dec 2026 12:20:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 552BD606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=Ivl4OjbQ
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796732433; h=Message-ID:Date:MIME-Version:Subject:From:To:Content-Type;
	bh=0/fA7dAXZriGSJKwuIS9l8aLe5JdGa1L+s5VSIzbFZs=;
	b=Ivl4OjbQuWm1rfONw+quXLLKezqORfoWYsTrBNG5RjFs9VZWq6ATN3Y4DBehe9eYL6/4mbXwT5ZPATlxPgNWK6keMitAqR7Y9TmvnWCbvYQyweclYd1Foq8yJqVVueZ/BL7tFwvQED/eGNH2mww0AerqNU9T99HqFw+bnWeeznM=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R121e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033040069076;MF=joseph.qi@linux.alibaba.com;NM=1;PH=DS;RN=5;SR=0;TI=SMTPD_---0XGjPXlq_1796732431;
Received: from 30.221.145.243(mailfrom:joseph.qi@linux.alibaba.com fp:SMTPD_---0XGjPXlq_1796732431 cluster:ay36)
          by smtp.aliyun-inc.com;
          Tue, 08 Dec 2026 20:20:31 +0800
Message-ID: <ff2fbf42-1423-45d1-bb0c-5459e80aa4fd@linux.alibaba.com>
Date: Tue, 8 Dec 2026 20:20:31 +0800
X-Mailing-List: sashiko@lists.linux.dev
List-Id: <sashiko.lists.linux.dev>
List-Post: <mailto:sashiko@lists.linux.dev>
List-Help: <mailto:sashiko+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] email: update policy for the ocfs2 subsystem
From: Joseph Qi <joseph.qi@linux.alibaba.com>
To: sashiko@lists.linux.dev, Roman Gushchin <roman.gushchin@linux.dev>
Cc: Mark Fasheh <mark@fasheh.com>, Joel Becker <jlbec@evilplan.org>,
 Heming Zhao <heming.zhao@suse.com>
References: <20260901022002.543485-1-joseph.qi@linux.alibaba.com>
In-Reply-To: <20260901022002.543485-1-joseph.qi@linux.alibaba.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Gentle ping...

On 9/1/26 10:20 AM, Joseph Qi wrote:
> Cc review comments to ocfs2-devel list as well.
> 
> Signed-off-by: Joseph Qi <joseph.qi@linux.alibaba.com>
> ---
>  sashiko.dev/email_policy.toml | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
> 
> diff --git a/sashiko.dev/email_policy.toml b/sashiko.dev/email_policy.toml
> index e6e4fb5..5b68eb1 100644
> --- a/sashiko.dev/email_policy.toml
> +++ b/sashiko.dev/email_policy.toml
> @@ -320,7 +320,8 @@ reply_to_author = true
>  send_positive_review = true
>  cc = ["Mark Fasheh <mark@fasheh.com>",
>        "Joel Becker <jlbec@evilplan.org>",
> -      "Joseph Qi <joseph.qi@linux.alibaba.com>"]
> +      "Joseph Qi <joseph.qi@linux.alibaba.com>",
> +      "ocfs2-devel@lists.linux.dev"]
>  
>  [subsystems.linux-serial]
>  lists = ["linux-serial@vger.kernel.org"]

